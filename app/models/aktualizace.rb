# frozen_string_literal: true

require 'ox'
require 'zip'
# trida pro aktualizaci adres
class Aktualizace
  # konstruktor, vypne pripadne logovani a z inicializuje promenne
  def initialize(disable_log: true)
    ActiveRecord::Base.logger.level = 1 if disable_log
    @hlavicka = nil
    @nynejsi_soubor = nil
  end

  # Orchestrates download and processing of RUIAN VFR files from the CUZK directory service.
  #
  # Workflow (monthly full snapshots):
  #   - CUZK publishes monthly full-state snapshots at https://services.cuzk.gov.cz/vfr/YYYYMM/
  #   - Every file has TypDavky: Plna — no incremental diffs exist.
  #   - Always fetches only the latest available month (~6260 OB_UKSH + 2 ST_* files).
  #   - Previous months are older snapshots of the same data; skipping them is intentional.
  #
  # dry_run: when true, the method downloads files and parses XML but rolls back all DB changes.
  #          Use for smoke-testing schema compatibility without touching production data.
  #
  # Usage:
  #   Aktualizace.aktualizuj              # full run
  #   Aktualizace.aktualizuj(dry_run: true)
  def self.aktualizuj(dry_run: false) # rubocop:disable Metrics/MethodLength
    vf = Aktualizace::VymennyFormat.new
    odkazy_souboru = vf.vrat_seznam_linku

    delay = Nastaveni::Aktualizace::REQUEST_DELAY_SECONDS
    celkem = odkazy_souboru.size
    celkove_sekundy = celkem * delay
    hodiny = (celkove_sekundy / 3600).floor
    minuty = ((celkove_sekundy % 3600) / 60).ceil
    puts "[Aktualizace] Nalezeno #{celkem} souboru ke stazeni, " \
         "odhadovana doba: #{hodiny}h #{minuty}min (pri #{delay}s/req)"

    # Ensure download + history dirs exist (fresh containers ship without runtime data dirs).
    FileUtils.mkdir_p(Nastaveni::Aktualizace.dir)
    FileUtils.mkdir_p(Nastaveni::Aktualizace.historie_dir)

    Aktualizace::VymennyFormat.stahni_soubory_seznam(Nastaveni::Aktualizace.dir, odkazy_souboru, delay: delay)

    vysledek = Aktualizace.new.zpracuj(dry_run: dry_run)

    # Watchdog: po realnem behu over, ze data realne pokrocila na nejnovejsi verzi.
    # :import_zaostava je tvrde selhani — raise, aby cron skoncil nenulove a bylo to videt.
    unless dry_run
      raise '[WATCHDOG] Import dobehl, ale data nepokrocila na nejnovejsi verzi CUZK' \
        if Aktualizace.zkontroluj_aktualnost == :import_zaostava
    end

    vysledek
  end

  # Watchdog cerstvosti dat. Vola se po mesicnim behu (a da se spustit samostatne).
  # Vraci:
  #   :import_zaostava — CUZK nabizi novejsi mesic nez mame nactenou => realne selhani importu (volajici raisne)
  #   :zdroj_zaostava  — CUZK nema novejsi, ale nase data jsou starsi nez prah_dni => zaostava zdroj (jen varovani)
  #   :aktualni        — vse v poradku
  #   :prazdno         — v DB neni zadna Hlavicka
  def self.zkontroluj_aktualnost(prah_dni: 40)
    hlavicka = Typ::Hlavicka.order(datum: :desc).first
    if hlavicka.nil?
      nahlas_problem('[WATCHDOG] Zadna Typ::Hlavicka v DB — data nikdy nenactena', error: true)
      return :prazdno
    end

    stav_k = hlavicka.datum.to_date
    stari_dni = (Date.today - stav_k).to_i
    # CUZK adresar je mesic dne PRED "stav k" (soubor 20260430 v adresari 202604 => Hlavicka 2026-05-01).
    nas_mesic = (stav_k - 1).strftime('%Y%m')

    nejnovejsi = begin
      Aktualizace::VymennyFormat.new.nejnovejsi_dostupny_mesic
    rescue StandardError => e
      Rails.logger.warn("[WATCHDOG] Nepodarilo se zjistit nejnovejsi mesic z CUZK: #{e.message}")
      nil
    end

    if nejnovejsi && nejnovejsi > nas_mesic
      nahlas_problem("[WATCHDOG] CUZK nabizi novejsi data (#{nejnovejsi}) nez nactena " \
                     "(#{nas_mesic}, stav k #{stav_k}) — import nenacetl nova data", error: true)
      :import_zaostava
    elsif stari_dni > prah_dni
      nahlas_problem("[WATCHDOG] Data stara #{stari_dni} dni (stav k #{stav_k}), " \
                     "CUZK nema novejsi (#{nejnovejsi || 'neznamo'}) — zaostava zdroj", error: false)
      :zdroj_zaostava
    else
      puts "[WATCHDOG] OK — data aktualni (stav k #{stav_k}, #{stari_dni} dni, CUZK nejnovejsi #{nejnovejsi})"
      :aktualni
    end
  end

  # Zaloguje problem (ERROR/WARN), posle na STDERR (-> do cron logu) a do Sentry, pokud je aktivni.
  def self.nahlas_problem(zprava, error:)
    Rails.logger.public_send(error ? :error : :warn, zprava)
    warn zprava
    return unless defined?(Sentry) && Sentry.respond_to?(:capture_message)

    Sentry.capture_message(zprava, level: error ? :error : :warning)
  end
  private_class_method :nahlas_problem

  # Processes all downloaded VFR files from the aktualizace directory.
  # dry_run: when true, parses and validates each file but rolls back all DB writes.
  def zpracuj(dry_run: false)
    puts "[Aktualizace] Rezim: #{dry_run ? 'DRY RUN (zadne zmeny v DB)' : 'PRODUKCNI'}"
    begin
      # Drop indexes to speed up bulk inserts; restored in the ensure block regardless.
      # Kept inside begin so a failure mid-drop still triggers Index.up in ensure.
      Index.down
      d = Nastaveni::Aktualizace.dir
      Dir.glob(["#{d}*.xml.gz", "#{d}*.xml.zip", "#{d}*.xml"]).sort.each do |file|
        start_at = Time.now
        print file
        @queries = { deletes: [], inserts: [] }
        @nynejsi_soubor = File.basename(file)
        data = zpracuj_soubor(file)
        zpracuj_data(data)
        zpracovat = over_verzi_a_typ
        zaverecny_zpracovani(file, zpracovat, dry_run: dry_run)
        puts " in #{(Time.now - start_at).round(3)}secs" \
             " (#{@queries[:inserts].size} inserts, #{@queries[:deletes].size} deletes)"
      end
    rescue StandardError => e
      raise e
    ensure
      Index.up
    end
  end

  # nacte a pripadne rozbali soubor, prevede ze xml do hashe
  def zpracuj_soubor(file_path)
    # rozbaleni z gunzipu
    if file_path.end_with?('.xml.zip')
      f = Aktualizace.unzip(file_path)
    elsif file_path.end_with?('.xml.gz')
      f = Aktualizace.gunzip(file_path)
    else
      File.open(file_path, 'rb') { |i| f = i.read }
    end

    # parsovani xml souboru
    doc = Ox.parse(f)
    root = doc.root

    # prevod na ruby hash
    Typ.xml_to_hash(root)
  end

  # Commits queries for one file inside a transaction, then moves file to history dir.
  # In dry_run mode the transaction is rolled back — no data is written to DB and the
  # file is NOT moved to history so it can be re-processed on a real run.
  def zaverecny_zpracovani(file, zpracovat, dry_run: false)
    ActiveRecord::Base.transaction do
      spust_dotazy if zpracovat
      raise ActiveRecord::Rollback, 'dry run — rolling back' if dry_run

      FileUtils.mv(file, Nastaveni::Aktualizace.historie_dir + File.basename(file))
    end
  end

  # zpracuje hash, projizdi strukturu a snazi ze najit na jednotlive tagy najit objekt dedici z tridy Typ
  def zpracuj_data(obj)
    if obj.is_a?(Hash)
      obj.each do |k, v|
        # zjistime jestli dany tag ma odpovidajici model
        klass = Typ.get_subclass_if_exists(k.to_s.camelize)
        # pokud ma, ale hodnota obsahuje ten samy klic taky, tak se vnorime
        if !klass.nil? && v.is_a?(Hash) && !v[k].nil?
          zpracuj_data(v)
        elsif !klass.nil? # pokud ano zpracujeme
          if v.is_a?(Array)
            v.each do |v|
              zpracuj_objekt(klass, v)
            end
          else
            zpracuj_objekt(klass, v)
          end
        else # pokud ne vnorime se do tagu a akci opakujeme
          zpracuj_data(v)
        end
      end
    else
      puts obj.inspect
      # Only called when an XML node has no further children and no matching model class.
      raise 'nezpracovany tag v xml (xml cast bez potomku bez odpovidajiciho modelu)'
    end
  end

  # vytvori a naplni objekt z dane tridy a dat
  def zpracuj_objekt(klass, data)
    data[:nynejsi_soubor] = @nynejsi_soubor if klass == Typ::Hlavicka
    # zavolame pretizenou metodu v dane tride a predame ji data na zpracovani a vracime vytvoreny a naplneny objekt daty
    o = klass.vytvor_objekt(data)
    # pokud je objekt hlavicka ulozime si ji pro dalsi kontrolu
    @hlavicka = o if klass == Typ::Hlavicka
    # ulozime si dotazy vytvorene objektem
    @queries[:deletes] += o.deletes
    @queries[:inserts] += o.inserts
  end

  # Validates file type, record type, and batch type of the currently processed file.
  #
  # Allowed typ_souboru values (extended for new CUZK endpoint):
  #   Legacy:  OB_UZSZ, ST_ZZSZ, ST_UZSZ
  #   New:     OB_UKSH, ST_UKSH  (monthly full snapshots from services.cuzk.gov.cz/vfr/)
  #
  # New UKSH files are always TypDavky: Plna — the old incremental (Prirustek) branch
  # no longer applies to them. We skip chain-of-custody version checks for Plna files
  # because each monthly snapshot is authoritative and self-contained.
  ALLOWED_TYP_SOUBORU = %w[OB_UZSZ ST_ZZSZ ST_UZSZ OB_UKSH ST_UKSH].freeze

  # Full-snapshot types that are always Plna and need no incremental continuity check.
  FULL_SNAPSHOT_TYPES = %w[OB_UKSH ST_UKSH].freeze

  def over_verzi_a_typ
    transakce_od = @hlavicka.transakce_od
    posledni = Typ::Hlavicka.order('datum DESC').first

    # Validate typ_souboru against the known allowlist.
    unless ALLOWED_TYP_SOUBORU.include?(@hlavicka.typ_souboru)
      raise "typ souboru '#{@hlavicka.typ_souboru}' neni podporovan. Povolene typy: #{ALLOWED_TYP_SOUBORU.join(', ')}"
    end

    # Only valid (current/active) records are accepted.
    raise 'typ zaznamu soubor musi byt typu Platne' unless @hlavicka.typ_zaznamu.eql?('Platne')

    # Full-snapshot files (UKSH) are always Plna — no chain-of-custody checks needed.
    # Each monthly snapshot is authoritative and replaces previous data for its scope.
    if FULL_SNAPSHOT_TYPES.include?(@hlavicka.typ_souboru)
      unless @hlavicka.typ_davky.eql?('Plna')
        raise "UKSH soubory musi mit typ_davky Plna, nalezeno: #{@hlavicka.typ_davky}"
      end

      return true
    end

    # Legacy UZSZ path: same logic as before.
    if posledni.blank? || %w[OB_UZSZ ST_UZSZ].include?(@hlavicka.typ_souboru)
      # First load must be a full copy starting from transaction 0.
      raise 'prvni verze musi byt typ Plna a od verze 0' if !@hlavicka.typ_davky.eql?('Plna') && transakce_od != 0
    else
      raise 'nasledujici nahravana data musi mit typ davky Prirustek' unless @hlavicka.typ_davky.eql?('Prirustek')

      # Skip already-imported incremental file.
      if posledni.trans_do.id >= transakce_od
        return false
      elsif posledni.nynejsi_soubor != @hlavicka.predchozi_soubor && posledni.typ_davky.eql?('Prirustek')
        raise 'nahravana verze nenasleduje verzi posledni'
      end

      raise 'verze vfr nesedi s predchozi verzi' if posledni.verze_vfr != @hlavicka.verze_vfr
    end

    true
  end

  # Batch size for multi-row REPLACE INTO statements.
  # 1000 rows keeps individual packets well under MySQL's default max_allowed_packet (16 MB).
  INSERT_BATCH_SIZE = 1_000

  # Executes buffered queries. DELETEs run first, per-statement (order matters for FK deps).
  # INSERTs are grouped by table and dispatched as multi-row REPLACE INTO batches of
  # INSERT_BATCH_SIZE rows, reducing round-trips from O(n) to O(n/batch_size).
  #
  # @queries[:inserts] contains a mix of:
  #   - Hash structs { table:, columns:, quoted_values: } — produced by Typ#to_insert_row
  #   - String SQL    "DELETE FROM ..." — produced by Typ#to_delete_self_sql for zanikle prvky
  def spust_dotazy
    conn = ActiveRecord::Base.connection

    @queries[:deletes].each { |d| conn.execute(d) }

    # Separate zanikle-prvek DELETEs (SQL strings) from normal insert rows (hashes).
    delete_sqls, insert_rows = @queries[:inserts].partition { |i| i.is_a?(String) }
    delete_sqls.each { |d| conn.execute(d) }

    flush_insert_batches(conn, insert_rows)
  end

  # rozbali gunzip
  def self.gunzip(data)
    open(data, 'rb') { |io| return Zlib::GzipReader.new(io).read }
  end

  def self.unzip(data)
    Zip::File.open(data).entries.first.get_input_stream.read
  end

  private

  # Groups insert row hashes by target table and flushes them in multi-row REPLACE INTO batches.
  def flush_insert_batches(conn, insert_rows)
    insert_rows.group_by { |r| r[:table] }.each do |table, rows|
      # All rows for the same table share the same column list (schema is static).
      col_list = rows.first[:columns].map { |c| "`#{c}`" }.join(', ')

      rows.each_slice(INSERT_BATCH_SIZE) do |batch|
        values_clause = batch.map { |r| "(#{r[:quoted_values].join(', ')})" }.join(', ')
        conn.execute("REPLACE INTO `#{table}` (#{col_list}) VALUES #{values_clause}")
      end
    end
  end
end
