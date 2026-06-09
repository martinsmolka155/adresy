class Adresa

  AC_OBEC = 1
  AC_ULICE = 2
  AC_CISLO_POPISNE_ULICE = 4
  AC_CISLO_POPISNE_CAST_OBCE = 5
  AC_VSECHNO = 6

  ATRIBUTY = [:psc, :kraj, :okres, :obec, :cast_obce, :ulice, :cislo_popisne, :cislo_orientacni, :cislo_evidencni, :kod_adresy, :kod_obce, :kod_casti_obce, :kod_ulice]
  #attr_accessor ATRIBUTY
  attr_accessor :psc, :kraj, :okres, :obec, :cast_obce, :ulice, :cislo_popisne, :cislo_orientacni, :cislo_evidencni, :kod_adresy, :kod_obce, :kod_casti_obce, :kod_ulice

  def initialize(adr_hash={})
    adr_hash.compact!
    self.kod_adresy = -1
    adr_hash.each_pair do |key, value|
      self.send("#{key}=", value)
    end
  end

  def kod
    self.kod_adresy
  end

  def kod=(x)
    self.kod_adresy = x
  end

  def to_param
    self.kod_adresy
  end

  def errors
    @errors ||= []
  end

  def self.pro_data_hash(adr_hash)
    self.pro_data(adr_hash[:kraj], adr_hash[:okres], adr_hash[:obec], adr_hash[:cast_obce], adr_hash[:ulice], adr_hash[:cislo_popisne], adr_hash[:cislo_orientacni], adr_hash[:cislo_evidencni], adr_hash[:psc])
  end

  def self.pro_data(kraj, okres, obec, cast_obce, ulice, cislo_popisne, cislo_orientacni, cislo_evidencni, psc)
    adr_misto = self.kod_a_adresa_podle_adresy(kraj, okres, obec, cast_obce, ulice, cislo_popisne, cislo_orientacni, cislo_evidencni, psc, true)
    return nil if adr_misto.to_a.size != 1
    adresa = Adresa.new(adr_misto.first.attributes)
  end

  def self.pro_kod(kod)

    adr_misto = adresa_podle_kodu_s_kodem(kod)
    return nil if adr_misto.blank?
    adresa = Adresa.new(adr_misto.first.attributes)
#    Rails.logger.debug("ADR_MISTO:"+adr_misto.to_yaml)
#    Rails.logger.debug("ADRESA:"+adresa.to_yaml)
    adresa
  end

  def self.se_vsemi_kody_pro_kod(kod)
    adr_misto = self.adresa_podle_kodu_s_kodem(kod, true)
    return nil if adr_misto.blank?
    adresa = Adresa.new(adr_misto.first.attributes)
  end

  # Live address search for the autocomplete endpoint.
  #
  # Parses a free-text query into (street, number, town) components and
  # executes a prefix-indexed SQL join:
  #   rn_ulice.nazev              LIKE 'street%'  (indexed)
  #   rn_obec.nazev               LIKE 'town%'    (indexed)
  #   cislo_domovni               LIKE 'number%'  (indexed)  — cp match
  #   cislo_orientacni_hodnota    = num            (indexed)  — co match
  #
  # The extracted number token is matched against BOTH cislo_domovni (cp)
  # AND cislo_orientacni_hodnota (co), so a user who types the orientation
  # number (e.g. "23" for an address with cp=92, co=23) still gets a hit.
  #
  # Falls back to a town-only search when no street token is detected.
  # For pure-text queries without a comma, also tries "Obec Ulice" splits
  # (e.g. "Olomouc Černá cesta") before giving up.
  # Returns at most 10 results as [{kod:, label:}] hashes.
  def self.vyhledej(query) # rubocop:disable Metrics/MethodLength,Metrics/AbcSize,Metrics/CyclomaticComplexity,Metrics/PerceivedComplexity
    query = query.to_s.strip
    return [] if query.length < 2

    ulice_cast, cislo_cast, obec_cast = parse_query(query)

    rows = if ulice_cast.present?
             # Street (or combined obec+street token) was identified by the parser.
             results = search_with_street(ulice_cast, cislo_cast, obec_cast).limit(10).to_a

             # When obec is unknown (no comma in query) and search_with_street returned
             # nothing, the "street" token may actually be "Obec Ulice" concatenated.
             # Example: "Olomouc černá cesta 23" → ulice_cast="Olomouc černá cesta", cislo_cast="23"
             # Try obec-ulice splits, passing the extracted cislo through.
             if results.empty? && obec_cast.nil?
               find_by_obec_ulice_split(ulice_cast, cislo_cast)
             else
               results
             end
           else
             # No comma, no number token — query is pure text.
             # Try town first; if empty try as street prefix (e.g. "Václavské náměstí").
             town_results = search_by_town(obec_cast || query, cislo_cast).limit(10).to_a
             if town_results.any?
               town_results
             else
               street_results = search_with_street(obec_cast || query, cislo_cast, nil).limit(10).to_a
               if street_results.any?
                 street_results
               else
                 # Last resort: try "Obec Ulice" splits (no comma, no digits).
                 # Up to MAX_OBEC_ULICE_SPLITS candidate splits, earliest exit.
                 find_by_obec_ulice_split(obec_cast || query, cislo_cast)
               end
             end
           end

    rows.map do |row|
      { kod: row[:kod_adresy], label: format_label(row) }
    end
  end

  # Splits a free-text address query into street, number and town fragments.
  #
  # Strategy:
  #   - Comma present → left part is street+number, right part is town.
  #   - No comma → scan left-to-right for first digit token; everything before
  #     is the street, the digit token is the number, the rest is town.
  #   - Pure text (no comma, no digits) → returns [nil, nil, raw] so the
  #     caller can attempt Obec-Ulice splits via find_by_obec_ulice_split.
  def self.parse_query(raw) # rubocop:disable Metrics/MethodLength,Metrics/AbcSize
    if raw.include?(',')
      parts = raw.split(',', 2).map(&:strip)
      left  = parts[0]
      town  = parts[1].presence

      # Left part may be "Ulice 12" or just "Ulice"
      if (m = left.match(/\A(.+?)\s+(\d+\w*)\s*\z/))
        [m[1].strip, m[2].strip, town]
      else
        [left, nil, town]
      end
    elsif (m = raw.match(/\A(.*?)\s+(\d+\w*)(?:\s+(.+))?\z/))
      # No comma — look for the first number token
      street = m[1].strip.presence
      number = m[2].strip
      town   = m[3]&.strip.presence
      [street, number, town]
    else
      # Pure text with no digits — could be a town or a street name.
      # Return nil street so vyhledej falls through to Obec-Ulice split logic.
      [nil, nil, raw]
    end
  end
  private_class_method :parse_query

  # Maximum number of "Obec Ulice" token-split candidates to try.
  # Each candidate fires one DB query — keep this low to avoid DB hammering.
  MAX_OBEC_ULICE_SPLITS = 3

  # Builds an SQL fragment and bind values to match a user-supplied number
  # token against both cislo_domovni (cp) and cislo_orientacni (co).
  #
  # The number token may be a pure integer ("23") or include a letter suffix
  # ("12a"). The two DB columns are separate ints/varchars, both indexed:
  #   cislo_domovni              — int, prefix LIKE (indexed)
  #   cislo_orientacni_hodnota   — int, exact match (indexed)
  #   cislo_orientacni_pismeno   — varchar(1), prefix LIKE (indexed)
  #
  # Returns [sql_fragment, binds_array] so callers can use it as:
  #   scope.where(*cislo_filter_clause(cislo, table_alias))
  # or interpolate the fragment into raw SQL with separate bind values.
  #
  # When cislo is blank, returns [nil, []] — callers must guard.
  def self.cislo_filter_clause(cislo, table_alias) # rubocop:disable Metrics/MethodLength
    return [nil, []] if cislo.blank?

    t = table_alias
    match = cislo.to_s.downcase.match(/\A(\d+)([a-z]*)\z/)
    num_str, letter = match&.captures || [nil, nil]

    # Unrecognised token format — fall back to cp-only LIKE to avoid wrong results.
    return ["#{t}.cislo_domovni LIKE ?", ["#{cislo}%"]] if num_str.nil?

    num = num_str.to_i

    if letter.present?
      # e.g. "12a" — cp prefix OR (co_hodnota = 12 AND co_pismeno LIKE 'a%')
      # rubocop:disable Layout/LineLength
      sql = "(#{t}.cislo_domovni LIKE ? OR (#{t}.cislo_orientacni_hodnota = ? AND #{t}.cislo_orientacni_pismeno LIKE ?))"
      # rubocop:enable Layout/LineLength
      binds = ["#{num_str}%", num, "#{letter}%"]
    else
      # e.g. "23" — match cp prefix OR co_hodnota exact (both indexed)
      sql = "(#{t}.cislo_domovni LIKE ? OR #{t}.cislo_orientacni_hodnota = ?)"
      binds = ["#{num_str}%", num]
    end

    [sql, binds]
  end
  private_class_method :cislo_filter_clause

  # Tries splitting a pure-text query as "Obec Ulice" by varying the boundary
  # between obec tokens and ulice tokens. Iterates from the smallest obec prefix
  # (1 token) upward, returning on the first split that yields results.
  #
  # Example for "Olomouc černá cesta":
  #   split 1: obec="Olomouc",        ulice="černá cesta"  ← likely hit
  #   split 2: obec="Olomouc černá",  ulice="cesta"
  #   split 3: obec="Olomouc černá cesta", ulice=""        ← skipped (empty ulice)
  #
  # Uses STRAIGHT_JOIN so MySQL drives from rn_ulice (selective LIKE prefix)
  # rather than from rn_obec, which is critical for large towns like Praha
  # where the default join order produces an expensive nested-loop scan.
  def self.find_by_obec_ulice_split(text, cislo)
    tokens = text.to_s.split
    return [] if tokens.size < 2

    1.upto([tokens.size - 1, MAX_OBEC_ULICE_SPLITS].min) do |boundary|
      obec_prefix  = tokens.first(boundary).join(' ')
      ulice_prefix = tokens.drop(boundary).join(' ')
      next if ulice_prefix.blank?

      results = search_with_street_straight_join(ulice_prefix, cislo, obec_prefix)
      return results if results.any?
    end

    []
  end
  private_class_method :find_by_obec_ulice_split

  # Optimised variant of search_with_street that forces MySQL to start the join
  # from rn_ulice via STRAIGHT_JOIN. Used exclusively by find_by_obec_ulice_split
  # where both an ulice prefix AND an obec prefix are always present — the ulice
  # LIKE filter is highly selective and far cheaper as the driving table.
  def self.search_with_street_straight_join(ulice_prefix, cislo, obec_prefix) # rubocop:disable Metrics/MethodLength
    am   = AdresniMisto.table_name
    ul   = Ulice.table_name
    so   = StavebniObjekt.table_name
    co   = CastObce.table_name
    ob   = Obec.table_name

    cislo_sql, cislo_binds = cislo_filter_clause(cislo, am)
    cislo_clause = cislo_sql ? "AND #{cislo_sql}" : ''
    sql = <<~SQL
      SELECT STRAIGHT_JOIN
        #{am}.kod                                                       AS kod_adresy,
        #{ul}.nazev                                                     AS ulice,
        #{ob}.nazev                                                     AS obec,
        #{co}.nazev                                                     AS cast_obce,
        #{am}.adrp_psc                                                  AS psc,
        #{am}.cislo_domovni                                             AS cislo_popisne,
        CONCAT(IFNULL(#{am}.cislo_orientacni_hodnota,''),
               IFNULL(#{am}.cislo_orientacni_pismeno,''))               AS cislo_orientacni,
        #{so}.typ_kod                                                   AS typ_kod
      FROM #{ul}
      INNER JOIN #{am}  ON #{am}.ulice_kod   = #{ul}.kod
      INNER JOIN #{so}  ON #{so}.kod         = #{am}.stavobj_kod
      INNER JOIN #{co}  ON #{co}.kod         = #{so}.cobce_kod
      INNER JOIN #{ob}  ON #{ob}.kod         = #{co}.obec_kod
      WHERE #{ul}.nazev LIKE ?
        AND #{ob}.nazev LIKE ?
        #{cislo_clause}
      ORDER BY #{ob}.nazev, #{ul}.nazev, #{am}.cislo_domovni
      LIMIT 10
    SQL

    binds = ["#{ulice_prefix}%", "#{obec_prefix}%"] + cislo_binds
    ActiveRecord::Base.connection.exec_query(sql, 'SQL', binds).map(&:symbolize_keys)
  end
  private_class_method :search_with_street_straight_join

  # Runs the full join: AdresniMisto → Ulice → StavebniObjekt → CastObce → Obec.
  def self.search_with_street(ulice_prefix, cislo, obec_prefix) # rubocop:disable Metrics/MethodLength,Metrics/AbcSize
    am = AdresniMisto.table_name
    # rubocop:disable Layout/LineLength
    co_sql = "CONCAT(IFNULL(#{am}.cislo_orientacni_hodnota,''), IFNULL(#{am}.cislo_orientacni_pismeno,'')) AS cislo_orientacni"
    # rubocop:enable Layout/LineLength
    scope = AdresniMisto
            .select("#{am}.kod AS kod_adresy")
            .select("#{Ulice.table_name}.nazev AS ulice")
            .select("#{Obec.table_name}.nazev AS obec")
            .select("#{CastObce.table_name}.nazev AS cast_obce")
            .select("#{am}.adrp_psc AS psc")
            .select("#{am}.cislo_domovni AS cislo_popisne")
            .select(co_sql)
            .select("#{StavebniObjekt.table_name}.typ_kod AS typ_kod")
            .joins(:ulice)
            .joins(:stavebni_objekt)
            .joins(:cast_obce)
            .joins(:obec)
            .where("#{Ulice.table_name}.nazev LIKE ?", "#{ulice_prefix}%")

    cislo_sql, cislo_binds = cislo_filter_clause(cislo, am)
    scope = scope.where(cislo_sql, *cislo_binds) if cislo_sql
    scope = scope.where("#{Obec.table_name}.nazev LIKE ?", "#{obec_prefix}%") if obec_prefix.present?
    scope.order("#{Obec.table_name}.nazev, #{Ulice.table_name}.nazev, #{AdresniMisto.table_name}.cislo_domovni")
  end
  private_class_method :search_with_street

  # Fallback: search by town prefix only (for queries without a street name).
  def self.search_by_town(town_prefix, cislo) # rubocop:disable Metrics/MethodLength,Metrics/AbcSize
    am = AdresniMisto.table_name
    # rubocop:disable Layout/LineLength
    co_sql = "CONCAT(IFNULL(#{am}.cislo_orientacni_hodnota,''), IFNULL(#{am}.cislo_orientacni_pismeno,'')) AS cislo_orientacni"
    # rubocop:enable Layout/LineLength
    scope = AdresniMisto
            .select("#{am}.kod AS kod_adresy")
            .select('NULL AS ulice')
            .select("#{Obec.table_name}.nazev AS obec")
            .select("#{CastObce.table_name}.nazev AS cast_obce")
            .select("#{am}.adrp_psc AS psc")
            .select("#{am}.cislo_domovni AS cislo_popisne")
            .select(co_sql)
            .select("#{StavebniObjekt.table_name}.typ_kod AS typ_kod")
            .joins(:stavebni_objekt)
            .joins(:cast_obce)
            .joins(:obec)
            .where("#{Obec.table_name}.nazev LIKE ?", "#{town_prefix}%")

    cislo_sql, cislo_binds = cislo_filter_clause(cislo, am)
    scope = scope.where(cislo_sql, *cislo_binds) if cislo_sql
    scope.order("#{Obec.table_name}.nazev, #{AdresniMisto.table_name}.cislo_domovni")
  end
  private_class_method :search_by_town

  # Formats a result row into a human-readable address label.
  def self.format_label(row)
    parts = []
    parts << row[:ulice] if row[:ulice].present?
    cp = row[:cislo_popisne]
    co = row[:cislo_orientacni]
    if cp.present? && co.present?
      parts << "#{cp}/#{co}"
    elsif cp.present?
      parts << cp.to_s
    end
    obec = row[:obec]
    cast = row[:cast_obce]
    if cast.present? && cast != obec
      parts << "#{cast}, #{obec}"
    elsif obec.present?
      parts << obec
    end
    psc = row[:psc]
    parts << psc.to_s if psc.present?
    parts.join(', ')
  end
  private_class_method :format_label

  def self.vblank?(vysledek) #:nodoc:
    return true if vysledek.blank? #|| (vysledek.length == 1 && vysledek[0].blank?)
    false
  end

  # Delegates to Ruian.udelej_pole_hashu — kept for backward compatibility.
  def self.udelej_pole_hashu(neco, size = 0)
    Ruian.udelej_pole_hashu(neco, size)
  end

  def autocompleter(typ = nil, hodnota = nil, zavislost = nil, size = nil)
    #time_start = Time.now
    #return [Hash.new]
    #vysledek = []
    #pokud je identifikovano psc, hleda se podle nej
    typ = typ.to_i
    if typ == AC_OBEC && !hodnota.blank? && /(\d{3}\ \d{2})|\d{5}$/ === hodnota
      vysledek = hledej_podle_psc(hodnota)
    elsif typ == AC_OBEC
      vysledek = hledej_podle_obce(hodnota)
    elsif typ == AC_ULICE
      vysledek = hledej_podle_ulice(hodnota, zavislost)
    elsif typ == AC_CISLO_POPISNE_ULICE || typ == AC_CISLO_POPISNE_CAST_OBCE
      vysledek = hledej_podle_cisla(hodnota, zavislost, typ)
    end

    Adresa.udelej_pole_hashu(vysledek || [], size)
  end

  #hotovo
  # Vraci kraj, okres, obec, cast obce, ulice, cislo popisne, cislo orientacni, cislo evidencni, psc a soucet stavu
  # na zaklade kodu adresy (1 = všechny části adresy jsou platné, 0 = nějaká část adresy již platná není)
  # Priklad vypisu na id: [{"stav"=>"1", "psc"=>"77900", "ulice"=>"Čelakovského", "okres"=>"Olomouc", "obec"=>"Olomouc", "cislo_popisne"=>"1", "cislo_evidencni"=>nil, "kraj"=>"Olomoucký", "cast_obce"=>"Černovír", "cislo_orientacni"=>"7"}]
  def self.plna_adresa_podle_kodu(kod)
    Adresa.udelej_pole_hashu(adresa_podle_kodu_s_kodem(kod))
  end

  #hotovo
  # Vraci kody vsech polozek adresy: adresa, objekt, cobce, obec, okres, kraj
  # Priklad vypisu na id: [{"kod_kraje"=>"51", "kod_obce"=>"554499", "kod_casti_obce"=>"405507", "kod_ulice"=>"135933", "kod_objektu"=>"25234137", "kod_okresu"=>"3402", "kod_adresy"=>"25721836"}]
  def self.vsechny_kody_adresy(kod)
    raise ArgumentError, 'Value must be Integer or String' unless kod.kind_of?(String) || kod.kind_of?(Integer)
    kod = kod.to_i
    raise ArgumentError, 'Value must be positive number' if kod < 0

    vysledek = AdresniMisto.where(:kod => kod)
                           .select("`#{AdresniMisto.table_name}`.`kod` AS `adresa_kod`")
                           .select("`#{AdresniMisto.table_name}`.`ulice_kod` AS `kod_ulice`")
                           .select("`#{CastObce.table_name}`.`kod` AS `kod_casti_obce`")
                           .select("`#{Obec.table_name}`.`kod` AS `kod_obce`")
                           .select("`#{Okres.table_name}`.`kod` AS `kod_okresu`")
                           .select("`#{Vusc.table_name}`.`kod` AS `kod_kraje`")
                           .joins(:cast_obce)
                           .joins(:obec)
                           # LEFT JOIN: Praha (obec 554782) ma okres_kod NULL, INNER by Prahu zahodil.
                           .joins("LEFT OUTER JOIN `#{Okres.table_name}` ON `#{Okres.table_name}`.`kod` = `#{Obec.table_name}`.`okres_kod`")
                           .joins("LEFT OUTER JOIN `#{Vusc.table_name}` ON `#{Vusc.table_name}`.`kod` = `#{Okres.table_name}`.`vusc_kod`")

    #sql_adresy = "SELECT `#{Adresa::TABLE_NAME}`.`adresa_kod` AS `kod_adresy`," +
    #    "`#{Objekt::TABLE_NAME}`.`objekt_kod` AS `kod_objektu`," +
    #    "`#{Adresa::TABLE_NAME}`.`ulice_kod` AS `kod_ulice`," +
    #    "`#{CastObce::TABLE_NAME}`.`cobce_kod` AS `kod_casti_obce`," +
    #    "`#{Obec::TABLE_NAME}`.`obec_kod` AS `kod_obce`," +
    #    "`#{Okres::TABLE_NAME}`.`okres_kod` AS `kod_okresu`," +
    #    "`#{Kraj::TABLE_NAME}`.`kraj_kod` AS `kod_kraje`" +
    #    "FROM `#{Adresa::TABLE_NAME}`, `#{Objekt::TABLE_NAME}`, `#{CastObce::TABLE_NAME}`, `#{Obec::TABLE_NAME}`, `#{Okres::TABLE_NAME}`, `kraj`" +
    #    "WHERE `#{Adresa::TABLE_NAME}`.`adresa_kod` = '#{kod}' AND `#{Adresa::TABLE_NAME}`.`objekt_kod` = `#{Objekt::TABLE_NAME}`.`objekt_kod` AND `#{Objekt::TABLE_NAME}`.`cobce_kod` = `#{CastObce::TABLE_NAME}`.`cobce_kod` AND `#{CastObce::TABLE_NAME}`.`obec_kod` = `#{Obec::TABLE_NAME}`.`obec_kod` AND `#{Obec::TABLE_NAME}`.`okres_kod` = `#{Okres::TABLE_NAME}`.`okres_kod` AND `#{Okres::TABLE_NAME}`.`kraj_kod` = `#{Kraj::TABLE_NAME}`.`kraj_kod`"
    #vysledek = Adresa.connection.select_one(sql_adresy)

    return Array.new if vysledek.blank?
    Adresa.udelej_pole_hashu(vysledek)
  end

  #hotovo - od pohledu netreba nic delat
  # Stejne jako Adresa.kod_podle_adresy ale vraci i parametry: kraj, okres, obec, cast_obce, ulice, cislo_popisne, cislo_orientacni, cislo_evidencni, psc
  def self.kod_s_adresou_podle_adresy(kraj, okres, obec, cast_obce, ulice, cislo_popisne, cislo_orientacni, cislo_evidencni, psc)
    Adresa.udelej_pole_hashu(self.kod_a_adresa_podle_adresy(kraj, okres, obec, cast_obce, ulice, cislo_popisne, cislo_orientacni, cislo_evidencni, psc, true))
  end

  #hotovo - od pohledu netreba nic delat
  # Vraci kod adresy podle zadanych parametru (kraj, okres, obec, cast_obce, ulice, cislo_popisne, cislo_orientacni, cislo_evidencni, psc),
  # pokud hodnota neni uvedena musi byt zadano nil, potrebne je vyplnit minimalne jeden parametr. Metoda je schopna rozdelit obec/okres,
  # pokud je do jednoho zadano oboji oddeleno carkou, popripade jinym oddelovacem (krome pomlcky), to stejne plati i u cp/co (vcetne pomlcky)
  # a zaroven se metoda pokousi prehazovat cp/co a obec/cast obce. Pokud je název ulice stejný jako název obce popřípadě část obce, tak
  # se pokusí hledat záznam i bez názvu ulice, je to proto, že se běžně zadává město ulice název obce.
  # Priklad: Adresa.kod_podle_adresy(nil, nil, "Olomouc", nil, "Misakova", nil, "16", nil, 77900)
  def self.kod_podle_adresy(kraj, okres, obec, cast_obce, ulice, cislo_popisne, cislo_orientacni, cislo_evidencni, psc)
    Adresa.udelej_pole_hashu(self.kod_a_adresa_podle_adresy(kraj, okres, obec, cast_obce, ulice, cislo_popisne, cislo_orientacni, cislo_evidencni, psc, false))
  end

  private
  #hotovo - od pohledu netreba nic delat
  # Metoda volana metodami Adresa.kod_podle_adresy a Adresa.kod_s_adresou_podle_adresy, pouze ma posledni parametr urcujici co bude vracet
  def self.kod_a_adresa_podle_adresy(kraj, okres, obec, cast_obce, ulice, cislo_popisne, cislo_orientacni, cislo_evidencni, psc, nazvy)
    kraj.strip! unless kraj.blank?
    okres.strip! unless okres.blank?
    obec.strip! unless obec.blank?
    cast_obce.strip! unless cast_obce.blank?
    ulice.strip! unless ulice.blank?

    vysledek = Adresa.zkus_kod_podle_adresy(kraj, okres, obec, cast_obce, ulice, cislo_popisne, cislo_orientacni, cislo_evidencni, psc, nazvy)
    return vysledek unless Adresa.vblank?(vysledek)

    obec, cast_obce = Adresa.zjisti_pritomnost_obce_a_cast_obce(obec, cast_obce)

    vysledek = Adresa.zkus_kod_podle_adresy(kraj, okres, obec, cast_obce, ulice, cislo_popisne, cislo_orientacni, cislo_evidencni, psc, nazvy)
    return vysledek unless Adresa.vblank?(vysledek)

    cislo_popisne, cislo_orientacni = Adresa.zjisti_pritomnost_cisla_popisneho_a_cisla_orientacniho(kraj, okres, obec, cast_obce, ulice, cislo_popisne, cislo_orientacni, cislo_evidencni, psc)

    vysledek = Adresa.zkus_kod_podle_adresy(kraj, okres, obec, cast_obce, ulice, cislo_popisne, cislo_orientacni, cislo_evidencni, psc, nazvy)

    if !ulice.blank? && !obec.blank? && !cast_obce.blank? && (ulice.downcase == cast_obce.downcase || ulice.downcase == obec.downcase)
      vysledek = Adresa.zkus_kod_podle_adresy(kraj, okres, obec, cast_obce, nil, cislo_popisne, cislo_orientacni, cislo_evidencni, psc, nazvy)
      return vysledek unless Adresa.vblank?(vysledek)

      cislo_popisne, cislo_orientacni = Adresa.zjisti_pritomnost_cisla_popisneho_a_cisla_orientacniho(kraj, okres, obec, cast_obce, ulice, cislo_popisne, cislo_orientacni, cislo_evidencni, psc)

      vysledek = Adresa.zkus_kod_podle_adresy(kraj, okres, obec, cast_obce, nil, cislo_popisne, cislo_orientacni, cislo_evidencni, psc, nazvy)
    end

    vysledek
  end

  #hotovo, prepsano otestovat
  # totez co plna_adresa_podle_kodu(kod), akorad si lze vyzadat kod casti obce, kod ulice a kod obce
  # Priklad vypisu na id: [{"stav"=>"1", "psc"=>"77900", "ulice"=>"Čelakovského", "okres"=>"Olomouc", "obec"=>"Olomouc", "cislo_popisne"=>"1", "cislo_evidencni"=>nil, "kraj"=>"Olomoucký", "cast_obce"=>"Černovír", "cislo_orientacni"=>"7"}]
  def self.adresa_podle_kodu_s_kodem(kod, cobce_kod = false)
    raise ArgumentError, 'Value must be Integer or String' unless kod.kind_of?(String) || kod.kind_of?(Integer)
    kod = kod.to_i
    raise ArgumentError, 'Value must be positive number' if kod.to_i < 0

    vysledek = AdresniMisto.where(:kod => kod)
                           .select("CONCAT(IFNULL(`#{AdresniMisto.table_name}`.`cislo_orientacni_hodnota`,''), IFNULL(`#{AdresniMisto.table_name}`.`cislo_orientacni_pismeno`,'')) AS `cislo_orientacni`")
                           .select("IF(`#{StavebniObjekt.table_name}`.`typ_kod`=2,`#{AdresniMisto.table_name}`.`cislo_domovni`,NULL) AS `cislo_evidencni`")
                           .select("IF(`#{StavebniObjekt.table_name}`.`typ_kod`=1,`#{AdresniMisto.table_name}`.`cislo_domovni`,NULL) AS `cislo_popisne`")
                           .select("`#{AdresniMisto.table_name}`.`adrp_psc` AS `psc`")
                           .select("`#{CastObce.table_name}`.`nazev` AS `cast_obce`")
                           .select("`#{Obec.table_name}`.`nazev` AS `obec`")
                           .select("`#{Ulice.table_name}`.`nazev` AS `ulice`")
                           .select("`#{Okres.table_name}`.`nazev` AS `okres`")
                           .select("`#{Vusc.table_name}`.`nazev` AS `kraj`")
                           .select("`#{AdresniMisto.table_name}`.`kod` AS `kod_adresy`")
                           .select("`#{AdresniMisto.table_name}`.`ulice_kod` AS `kod_ulice`")
                           .select("`#{CastObce.table_name}`.`kod` AS `kod_casti_obce`")
                           .select("`#{Obec.table_name}`.`kod` AS `kod_obce`")
                           .joins(:cast_obce)
                           .joins(:obec)
                           # LEFT JOIN: Praha (obec 554782) ma okres_kod NULL, INNER by Prahu zahodil.
                           .joins("LEFT OUTER JOIN `#{Okres.table_name}` ON `#{Okres.table_name}`.`kod` = `#{Obec.table_name}`.`okres_kod`")
                           .joins("LEFT OUTER JOIN `#{Vusc.table_name}` ON `#{Vusc.table_name}`.`kod` = `#{Okres.table_name}`.`vusc_kod`")
                           .joins("LEFT JOIN `#{Ulice.table_name}` ON `#{AdresniMisto.table_name}`.`ulice_kod` = `#{Ulice.table_name}`.`kod`")

    if cobce_kod
      vysledek = vysledek.select("`#{CastObce.table_name}`.`kod` AS `kod_casti_obce`")
      vysledek = vysledek.select("`#{Obec.table_name}`.`kod` AS `kod_obce`")
      vysledek = vysledek.select("`#{Ulice.table_name}`.`kod` AS `kod_ulice`")
    end

    #sql_adresy = "SELECT IF(`#{Adresa::TABLE_NAME}`.`cisor_pis` IS NULL, `#{Adresa::TABLE_NAME}`.`cisor_hod`, CONCAT(`#{Adresa::TABLE_NAME}`.`cisor_hod`, `#{Adresa::TABLE_NAME}`.`cisor_pis`)) AS `cislo_orientacni`," +
    #    "IF(`#{Objekt::TABLE_NAME}`.`cisdom_typ` = '1', `#{Objekt::TABLE_NAME}`.`cisdom_hod`, NULL) AS `cislo_popisne`," +
    #    "IF(`#{Objekt::TABLE_NAME}`.`cisdom_typ` = '2', `#{Objekt::TABLE_NAME}`.`cisdom_hod`, NULL) AS `cislo_evidencni`," +
    #    "IF(`#{Adresa::TABLE_NAME}`.`ulice_kod` IS NULL, NULL, (SELECT `#{Ulice::TABLE_NAME}`.`nazev` FROM `#{Ulice::TABLE_NAME}`, `#{Adresa::TABLE_NAME}` WHERE `#{Ulice::TABLE_NAME}`.`ulice_kod` = `#{Adresa::TABLE_NAME}`.`ulice_kod` AND `#{Adresa::TABLE_NAME}`.`adresa_kod` = '#{kod}')) AS `ulice`," + sql_ulice_kod +
    #    "`#{Adresa::TABLE_NAME}`.`psc`," +
    #    "`#{CastObce::TABLE_NAME}`.`nazev` AS `cast_obce`," + sql_cobce_kod +
    #    "`#{Obec::TABLE_NAME}`.`nazev` AS `obec`," + sql_obec_kod +
    #    "`#{Okres::TABLE_NAME}`.`nazev` AS `okres`," +
    #    "`#{Kraj::TABLE_NAME}`.`nazev` AS `kraj`," +
    #    "(`#{Adresa::TABLE_NAME}`.`stav` + `#{Objekt::TABLE_NAME}`.`stav` + `#{CastObce::TABLE_NAME}`.`stav` + `#{Obec::TABLE_NAME}`.`stav` + `#{Okres::TABLE_NAME}`.`stav` + `#{Kraj::TABLE_NAME}`.`stav` + IF(`#{Adresa::TABLE_NAME}`.`ulice_kod` IS NULL, '1', (SELECT `#{Ulice::TABLE_NAME}`.`stav` FROM `#{Ulice::TABLE_NAME}`, `#{Adresa::TABLE_NAME}` WHERE `#{Ulice::TABLE_NAME}`.`ulice_kod` = `#{Adresa::TABLE_NAME}`.`ulice_kod` AND `#{Adresa::TABLE_NAME}`.`adresa_kod` = '#{kod}')) = '7') AS `stav`" +
    #    "FROM `#{Adresa::TABLE_NAME}`, `#{Objekt::TABLE_NAME}`, `#{CastObce::TABLE_NAME}`, `#{Obec::TABLE_NAME}`, `#{Okres::TABLE_NAME}`, `kraj`" +
    #    "WHERE `#{Adresa::TABLE_NAME}`.`adresa_kod` = '#{kod}' AND `#{Adresa::TABLE_NAME}`.`objekt_kod` = `#{Objekt::TABLE_NAME}`.`objekt_kod` AND `#{Objekt::TABLE_NAME}`.`cobce_kod` = `#{CastObce::TABLE_NAME}`.`cobce_kod` AND `#{CastObce::TABLE_NAME}`.`obec_kod` = `#{Obec::TABLE_NAME}`.`obec_kod` AND `#{Obec::TABLE_NAME}`.`okres_kod` = `#{Okres::TABLE_NAME}`.`okres_kod` AND `#{Okres::TABLE_NAME}`.`kraj_kod` = `#{Kraj::TABLE_NAME}`.`kraj_kod`"
    #vysledek = Adresa.connection.select_one(sql_adresy)

    return Array.new if vysledek.blank?
    vysledek
  end

  # Spojuje tabulky dokud pocet vysledku nedosahne max_length
  #def self.spoj_tabulky_a_dopln_zbytek(tabs, max_length)
  #  result = []
  #  i = 0
  #  while result.length < max_length && i < tabs.length
  #    x = self.connection.select_all(tabs[i])
  #    result = result + x
  #    i += 1
  #  end
  #  return result[0, max_length] if result.length > max_length
  #  return result
  #end

  #hotovo - od pohledu netreba nic delat
  # Pokusi se najit zaznam podle cisla popisneho/orientacniho a jejich ruzne kombinace
  def self.zjisti_pritomnost_cisla_popisneho_a_cisla_orientacniho(kraj, okres, obec, cast_obce, ulice, cislo_popisne, cislo_orientacni, cislo_evidencni, psc)
    if cislo_popisne.blank? && cislo_orientacni.blank?
      return nil, nil
    elsif cislo_orientacni.blank?
      cislo_p = Adresa.rozdel_cislo_popisne_orientacni(cislo_popisne)
    else
      cislo_p = Adresa.rozdel_cislo_popisne_orientacni(cislo_orientacni)
    end

    cp = cislo_popisne
    co = cislo_orientacni

    if cislo_p.length > 1
      cislo_popisne = cislo_p[1].strip
      cislo_orientacni = cislo_p[0].strip
    end

    vysledek = Adresa.zkus_kod_podle_adresy(kraj, okres, obec, cast_obce, ulice, cislo_popisne, cislo_orientacni, cislo_evidencni, psc)
    return cislo_popisne, cislo_orientacni unless Adresa.vblank?(vysledek)

    vysledek = Adresa.zkus_kod_podle_adresy(kraj, okres, obec, cast_obce, ulice, cislo_orientacni, cislo_popisne, cislo_evidencni, psc)
    return cislo_orientacni, cislo_popisne unless Adresa.vblank?(vysledek)

    vysledek = Adresa.zkus_kod_podle_adresy(kraj, okres, obec, cast_obce, ulice, cislo_popisne, nil, cislo_evidencni, psc)
    return cislo_popisne, nil unless Adresa.vblank?(vysledek)

    vysledek = Adresa.zkus_kod_podle_adresy(kraj, okres, obec, cast_obce, ulice, cislo_orientacni, nil, cislo_evidencni, psc)
    return cislo_orientacni, nil unless Adresa.vblank?(vysledek)

    vysledek = Adresa.zkus_kod_podle_adresy(kraj, okres, obec, cast_obce, ulice, nil, cislo_orientacni, cislo_evidencni, psc)
    return nil, cislo_orientacni unless Adresa.vblank?(vysledek)

    vysledek = Adresa.zkus_kod_podle_adresy(kraj, okres, obec, cast_obce, ulice, nil, cislo_popisne, cislo_evidencni, psc)
    return nil, cislo_popisne unless Adresa.vblank?(vysledek)

    [cp, co]
  end

  #hotovo - netreba nic delat
  # Rozdeli polozku podle vseho co neni cislo nebo pismeno od "a" az do "z"
  def self.rozdel_cislo_popisne_orientacni(polozka)
    polozka.downcase.split(/[^0-9a-z]/).reject(&:blank?)
  end

  #hotovo - netreba nic delat, vyzkouset
  # Zjisti zda existuje zaznam s nazvem obce/casti obce a jejich kombinace
  def self.zjisti_pritomnost_obce_a_cast_obce(obec, cast_obce)
    if obec.blank? && cast_obce.blank?
      return nil, nil
    elsif obec.blank?
      obec_p = Adresa.rozdel_obec_cast_obce(cast_obce)
    else
      obec_p = Adresa.rozdel_obec_cast_obce(obec)
    end

    ob = obec
    co = cast_obce

    if obec_p.length > 1
      if cast_obce.blank?
        cast_obce = obec_p[1].strip
        obec = obec_p[0].strip
      else
        obec = obec_p[0].strip
      end
    end

    vysledek = Adresa.zkus_kod_podle_adresy(nil, nil, obec, cast_obce, nil, nil, nil, nil, nil)
    return obec, cast_obce unless Adresa.vblank?(vysledek)

    vysledek = Adresa.zkus_kod_podle_adresy(nil, nil, cast_obce, obec, nil, nil, nil, nil, nil)
    return cast_obce, obec unless Adresa.vblank?(vysledek)

    vysledek = Adresa.zkus_kod_podle_adresy(nil, nil, obec, nil, nil, nil, nil, nil, nil)
    return obec, nil unless Adresa.vblank?(vysledek)

    vysledek = Adresa.zkus_kod_podle_adresy(nil, nil, cast_obce, nil, nil, nil, nil, nil, nil)
    return cast_obce, nil unless Adresa.vblank?(vysledek)

    vysledek = Adresa.zkus_kod_podle_adresy(nil, nil, nil, cast_obce, nil, nil, nil, nil, nil)
    return nil, cast_obce unless Adresa.vblank?(vysledek)

    vysledek = Adresa.zkus_kod_podle_adresy(nil, nil, nil, obec, nil, nil, nil, nil, nil)
    return nil, obec unless Adresa.vblank?(vysledek)

    [ob, co]
  end

  #hotovo - netreba nic delat
  # Rozdeli polozku do pole podle vseho co neni pismeno, tecka, pomlcka nebo mezera
  def self.rozdel_obec_cast_obce(polozka)
    polozka.to_s.split(/[^\w.\-\s]/)
  end

  #skoro hotovo, jeste se zeptat Honzy na nazvy = nil
  # Pokusi se najit zaznam podle presne zadanych parametru
  def self.zkus_kod_podle_adresy(kraj, okres, obec, cast_obce, ulice, cislo_popisne, cislo_orientacni, cislo_evidencni, psc, nazvy = false)
    podminky = kraj || okres || obec || cast_obce || ulice || cislo_popisne || cislo_orientacni || cislo_evidencni || psc
    try = true
    #try = nazvy.nil?
    #nazvy = !nazvy.nil?
    #sql_nazvy = ", IF(`#{Adresa::TABLE_NAME}`.`cisor_pis` IS NULL, `#{Adresa::TABLE_NAME}`.`cisor_hod`, CONCAT(`#{Adresa::TABLE_NAME}`.`cisor_hod`, `#{Adresa::TABLE_NAME}`.`cisor_pis`)) AS `cislo_orientacni`, `#{Adresa::TABLE_NAME}`.`psc`, IF(`#{Objekt::TABLE_NAME}`.`cisdom_typ` = '1', `#{Objekt::TABLE_NAME}`.`cisdom_hod`, NULL) AS `cislo_popisne`, IF(`#{Objekt::TABLE_NAME}`.`cisdom_typ` = '2', `#{Objekt::TABLE_NAME}`.`cisdom_hod`, NULL) AS `cislo_evidencni`, `#{CastObce::TABLE_NAME}`.`nazev` AS `cast_obce`, `#{Ulice::TABLE_NAME}`.`nazev` AS `ulice`, `#{Obec::TABLE_NAME}`.`nazev` AS `obec`, `#{Okres::TABLE_NAME}`.`nazev` AS `okres`, `#{Kraj::TABLE_NAME}`.`nazev` AS `kraj`"
    #sql_nazvy_bez_ulice = ", IF(`#{Adresa::TABLE_NAME}`.`cisor_pis` IS NULL, `#{Adresa::TABLE_NAME}`.`cisor_hod`, CONCAT(`#{Adresa::TABLE_NAME}`.`cisor_hod`, `#{Adresa::TABLE_NAME}`.`cisor_pis`)) AS `cislo_orientacni`, `#{Adresa::TABLE_NAME}`.`psc`, IF(`#{Objekt::TABLE_NAME}`.`cisdom_typ` = '1', `#{Objekt::TABLE_NAME}`.`cisdom_hod`, NULL) AS `cislo_popisne`, IF(`#{Objekt::TABLE_NAME}`.`cisdom_typ` = '2', `#{Objekt::TABLE_NAME}`.`cisdom_hod`, NULL) AS `cislo_evidencni`, `#{CastObce::TABLE_NAME}`.`nazev` AS `cast_obce`, NULL AS `ulice`, `#{Obec::TABLE_NAME}`.`nazev` AS `obec`, `#{Okres::TABLE_NAME}`.`nazev` AS `okres`, `#{Kraj::TABLE_NAME}`.`nazev` AS `kraj`"

    #sql_dotaz = "SELECT `#{Adresa::TABLE_NAME}`.`adresa_kod`, `#{Adresa::TABLE_NAME}`.`stav`#{nazvy ? sql_nazvy : ""} " +
    #    "FROM `#{Adresa::TABLE_NAME}`, `#{Objekt::TABLE_NAME}`, `#{CastObce::TABLE_NAME}`, `#{Ulice::TABLE_NAME}`, `#{Obec::TABLE_NAME}`, `#{Okres::TABLE_NAME}`, `#{Kraj::TABLE_NAME}` " +
    #    "WHERE `#{Adresa::TABLE_NAME}`.`objekt_kod` = `#{Objekt::TABLE_NAME}`.`objekt_kod` AND `#{Adresa::TABLE_NAME}`.`ulice_kod` = `#{Ulice::TABLE_NAME}`.`ulice_kod` AND `#{Objekt::TABLE_NAME}`.`cobce_kod` = `#{CastObce::TABLE_NAME}`.`cobce_kod` AND `#{CastObce::TABLE_NAME}`.`obec_kod` = `#{Obec::TABLE_NAME}`.`obec_kod` AND `#{Obec::TABLE_NAME}`.`okres_kod` = `#{Okres::TABLE_NAME}`.`okres_kod` AND `#{Okres::TABLE_NAME}`.`kraj_kod` = `#{Kraj::TABLE_NAME}`.`kraj_kod`"

    #sql_dotaz_bez_ulice = "SELECT `#{Adresa::TABLE_NAME}`.`adresa_kod`, `#{Adresa::TABLE_NAME}`.`stav`#{nazvy ? sql_nazvy_bez_ulice : ""} " +
    #    "FROM `#{Adresa::TABLE_NAME}`, `#{Objekt::TABLE_NAME}`, `#{CastObce::TABLE_NAME}`, `#{Obec::TABLE_NAME}`, `#{Okres::TABLE_NAME}`, `#{Kraj::TABLE_NAME}` " +
    #    "WHERE `#{Adresa::TABLE_NAME}`.`objekt_kod` = `#{Objekt::TABLE_NAME}`.`objekt_kod` AND `#{Objekt::TABLE_NAME}`.`cobce_kod` = `#{CastObce::TABLE_NAME}`.`cobce_kod` AND `#{CastObce::TABLE_NAME}`.`obec_kod` = `#{Obec::TABLE_NAME}`.`obec_kod` AND `#{Obec::TABLE_NAME}`.`okres_kod` = `#{Okres::TABLE_NAME}`.`okres_kod` AND `#{Okres::TABLE_NAME}`.`kraj_kod` = `#{Kraj::TABLE_NAME}`.`kraj_kod`"

    if cislo_orientacni.blank?
      cp_pismeno = nil
    else
      cislo_orientacni = cislo_orientacni.downcase.gsub(/[^0-9a-z]/, '')
      cp_pismeno = cislo_orientacni[cislo_orientacni.length - 1..cislo_orientacni.length - 1]
      if (cp_pismeno =~ /^[a-z]$/).nil?
        cp_pismeno = nil
      else
        cislo_orientacni = cislo_orientacni[0..cislo_orientacni.length - 2]
      end
    end

    sql_dotaz = AdresniMisto.select("`#{AdresniMisto.table_name}`.`kod` as kod_adresy")
                            .joins(:stavebni_objekt)
                            .joins(:cast_obce)
                            .joins(:obec)
                            # LEFT JOIN: Praha (obec 554782) ma okres_kod NULL, INNER by Prahu zahodil.
                            .joins("LEFT OUTER JOIN `#{Okres.table_name}` ON `#{Okres.table_name}`.`kod` = `#{Obec.table_name}`.`okres_kod`")
                            .joins("LEFT OUTER JOIN `#{Vusc.table_name}` ON `#{Vusc.table_name}`.`kod` = `#{Okres.table_name}`.`vusc_kod`")

    if nazvy
      sql_dotaz = sql_dotaz.select("IF(`#{AdresniMisto.table_name}`.`cislo_orientacni_pismeno` IS NULL, `#{AdresniMisto.table_name}`.`cislo_orientacni_hodnota`, CONCAT(`#{AdresniMisto.table_name}`.`cislo_orientacni_hodnota`, `#{AdresniMisto.table_name}`.`cislo_orientacni_pismeno`)) AS `cislo_orientacni`")
                           .select("`#{AdresniMisto.table_name}`.`adrp_psc` AS psc")
                           .select("IF(`#{StavebniObjekt.table_name}`.`typ_kod` = '1', `#{AdresniMisto.table_name}`.`cislo_domovni`, NULL) AS `cislo_popisne`")
                           .select("IF(`#{StavebniObjekt.table_name}`.`typ_kod` = '2', `#{AdresniMisto.table_name}`.`cislo_domovni`, NULL) AS `cislo_evidencni`")
                           .select("`#{CastObce.table_name}`.`nazev` AS `cast_obce`")
                           .select("`#{Obec.table_name}`.`nazev` AS `obec`")
                           .select("`#{Okres.table_name}`.`nazev` AS `okres`")
                           .select("`#{Vusc.table_name}`.`nazev` AS `kraj`")
                           .select("`#{AdresniMisto.table_name}`.`ulice_kod` AS `kod_ulice`")
                           .select("`#{CastObce.table_name}`.`kod` AS `kod_casti_obce`")
                           .select("`#{Obec.table_name}`.`kod` AS `kod_obce`")

    end

    #doplnim ulici nebo null, podle toho zda se hleda za pomoci ulice
    if ulice.blank?
      sql_dotaz = sql_dotaz.select('NULL AS `ulice`')
    else
      sql_dotaz = sql_dotaz.select("`#{Ulice.table_name}`.`nazev` AS `ulice`")
      sql_dotaz = sql_dotaz.joins(:ulice)
    end

    # a zde se dohodi podminky
    sql_dotaz = sql_dotaz.where("#{Vusc.table_name}.nazev" => kraj) unless kraj.blank?
    sql_dotaz = sql_dotaz.where("#{Okres.table_name}.nazev" => okres) unless okres.blank?
    sql_dotaz = sql_dotaz.where("#{Obec.table_name}.nazev" => obec) unless obec.blank?
    sql_dotaz = sql_dotaz.where("#{CastObce.table_name}.nazev" => cast_obce) unless cast_obce.blank?
    sql_dotaz = sql_dotaz.where("#{Ulice.table_name}.nazev" => ulice) unless ulice.blank?
    sql_dotaz = sql_dotaz.where("#{AdresniMisto.table_name}.adrp_psc" => psc) unless psc.blank?
    sql_dotaz = sql_dotaz.where("#{AdresniMisto.table_name}.cislo_orientacni_hodnota" => cislo_orientacni) unless cislo_orientacni.blank?
    sql_dotaz = sql_dotaz.where("#{AdresniMisto.table_name}.cislo_orientacni_pismeno" => cp_pismeno) unless cp_pismeno.blank?
    sql_dotaz = sql_dotaz.where("#{AdresniMisto.table_name}.cislo_domovni" => cislo_popisne, "#{StavebniObjekt.table_name}.typ_kod" => 1) unless cislo_popisne.blank?
    sql_dotaz = sql_dotaz.where("#{AdresniMisto.table_name}.cislo_domovni" => cislo_evidencni, "#{StavebniObjekt.table_name}.typ_kod" => 2) unless cislo_evidencni.blank?

    #sql_dotaz_bez_ulice = AdresniMisto.select("`#{AdresniMisto.table_name}`.`kod`")
    #.select("IF(`#{AdresniMisto.table_name}`.`cislo_orientacni_pismeno` IS NULL, `#{AdresniMisto.table_name}`.`cislo_orientacni_hodnota`, CONCAT(`#{AdresniMisto.table_name}`.`cislo_orientacni_hodnota`, `#{AdresniMisto.table_name}`.`cislo_orientacni_pismeno`)) AS `cislo_orientacni`,")
    #.select("`#{AdresniMisto.table_name}`.`adrp_psc`")
    #.select("IF(`#{StavebniObjekt.table_name}`.`typ` = '1', `#{StavebniObjekt.table_name}`.`cislo_domovni`, NULL) AS `cislo_popisne`")
    #.select("IF(`#{StavebniObjekt.table_name}`.`typ` = '2', `#{StavebniObjekt.table_name}`.`cislo_domovni`, NULL) AS `cislo_evidencni`")
    #.select("`#{CastObce.table_name}`.`nazev` AS `cast_obce`")
    #.select("NULL AS `ulice`")
    #.select("`#{Obec.table_name}`.`nazev` AS `obec`")
    #.select("`#{Okres.table_name}`.`nazev` AS `okres`")
    #.select("`#{Kraj.table_name}`.`nazev` AS `kraj`")
    #.joins(:stavebni_objekt)
    #.joins(:cast_obce)
    #.joins(:obec)
    #.joins(:okres)
    #.joins(:kraj)

    #podminky2 = {}
    #podminky2["#{Kraj.table_name}.nazev"] = kraj unless kraj.blank?
    #podminky2["#{Okres.table_name}.nazev"] = okres unless okres.blank?
    #podminky2["#{Obec.table_name}.nazev"] = obec unless obec.blank?
    #podminky2["#{CastObce.table_name}.nazev"] = cast_obce unless cast_obce.blank?
    #podminky2["#{Ulice.table_name}.nazev"] = ulice unless ulice.blank?
    #podminky2["#{AdresniMisto.table_name}.cislo_orientacni_hodnota"] = cislo_orientacni unless cislo_orientacni.blank?
    #podminky2["#{AdresniMisto.table_name}.cislo_orientacni_pismeno"] = cp_pismeno unless cp_pismeno.blank?
    #podminky2["#{AdresniMisto.table_name}.nazev"] = psc unless psc.blank?
    #podminky2["#{Ulice.table_name}.nazev"] = ulice unless ulice.blank?

    #podminky << "(#{Adresa.vrat_cast_sql_podminky(Kraj::TABLE_NAME, "nazev", kraj)} OR #{Adresa.vrat_cast_sql_podminky(Kraj::TABLE_NAME, "zkratka", kraj)})" unless kraj.blank?
    #podminky << "(#{Adresa.vrat_cast_sql_podminky(Okres::TABLE_NAME, "nazev", okres)} OR #{Adresa.vrat_cast_sql_podminky(Okres::TABLE_NAME, "zkratka", okres)})" unless okres.blank?
    #podminky << "(#{Adresa.vrat_cast_sql_podminky(Obec::TABLE_NAME, "nazev", obec)} OR #{Adresa.vrat_cast_sql_podminky(Obec::TABLE_NAME, "zkratka", obec)})" unless obec.blank?
    #podminky << "(#{Adresa.vrat_cast_sql_podminky(CastObce::TABLE_NAME, "nazev", cast_obce)} OR #{Adresa.vrat_cast_sql_podminky(CastObce::TABLE_NAME, "zkratka", cast_obce)})" unless cast_obce.blank?
    #podminky << "(#{Adresa.vrat_cast_sql_podminky(Ulice::TABLE_NAME, "nazev", ulice)} OR #{Adresa.vrat_cast_sql_podminky(Ulice::TABLE_NAME, "zkratka", ulice)})" unless ulice.blank?
    #podminky << Adresa.vrat_cast_sql_podminky(Adresa::TABLE_NAME, "cisor_hod", cislo_orientacni) unless cislo_orientacni.blank?
    #podminky << Adresa.vrat_cast_sql_podminky(Adresa::TABLE_NAME, "cisor_pis", cp_pismeno) unless cp_pismeno.blank?
    #podminky << "#{Adresa.vrat_cast_sql_podminky(Objekt::TABLE_NAME, "cisdom_hod", cislo_popisne)} AND #{Adresa.vrat_cast_sql_podminky(Objekt::TABLE_NAME, "cisdom_typ", 1)}" unless cislo_popisne.blank?
    #podminky << "#{Adresa.vrat_cast_sql_podminky(Objekt::TABLE_NAME, "cisdom_hod", cislo_evidencni)} AND #{Adresa.vrat_cast_sql_podminky(Objekt::TABLE_NAME, "cisdom_typ", 2)}" unless cislo_evidencni.blank?
    #podminky << Adresa.vrat_cast_sql_podminky(Adresa::TABLE_NAME, "psc", psc) unless psc.blank?

    return Array.new if podminky.blank? && try
    raise ArgumentError, 'You must enter 1 or more not blank parameters' if podminky.length < 1
    #sql_dotaz += " AND #{podminky.join(" AND ")};"
    #vysledek = self.connection.select_all(sql_dotaz)

    #if ulice.blank?
    #  sql_dotaz_bez_ulice += " AND #{podminky.join(" AND ")};"
    #  v = self.connection.select_all(sql_dotaz_bez_ulice)
    #  vysledek = vysledek.blank? ? v : vysledek + v
    #end

    vysledek = sql_dotaz.all
    return Array.new if vysledek.blank?
    vysledek
  end

  #private
  # hotovo - prekontrolovano
  # hledani podle psc nalezne vsechny casti obce s hledanym psc + doplni ostatni psc (jiz neplatna PSC, casti spadajici pod vice PSC)
  def hledej_podle_psc(psc)
    psc = psc.to_s.gsub(/\D/, '').to_i #pokud se posle psc ve tvaru XXX XX
    casti_s_hledanym_psc =
        CastObce.joins(:adresni_mista).where("#{AdresniMisto.table_name}.adrp_psc" => psc).pluck(:kod).uniq
    casti_obce_se_vsema_psc =
        CastObce.select("`#{CastObce.table_name}`.`kod` AS `kod_casti_obce`, `#{Obec.table_name}`.`kod` AS `kod_obce`, `#{Obec.table_name}`.`nazev` AS `nazev_obce`, `#{Okres.table_name}`.`nazev` AS `nazev_okresu`, `#{CastObce.table_name}`.`nazev` AS `nazev_casti_obce`, GROUP_CONCAT(DISTINCT `#{AdresniMisto.table_name}`.`adrp_psc` SEPARATOR ',') AS `psc`") #.order("`#{Obec.table_name}`.nazev")
                .joins(:adresni_mista)
                .joins(:obec) #puvodne includes
                # LEFT JOIN: Praha (obec 554782) ma okres_kod NULL (lezi pres 10 okresu),
                # INNER JOIN by vsechny radky Prahy zahodil.
                .joins("LEFT OUTER JOIN `#{Okres.table_name}` ON `#{Okres.table_name}`.`kod` = `#{Obec.table_name}`.`okres_kod`")
                .where(["`#{CastObce.table_name}`.`kod` IN (?) AND `#{AdresniMisto.table_name}`.`adrp_psc` IS NOT NULL", casti_s_hledanym_psc])
                .group("`#{CastObce.table_name}`.`nazev`")

    casti_obce_se_vsema_psc
  end

  # hotovo - prekontrolovano
  # hledani podle nazvu obce/casti obce nalezne vsechny casti obce a obce odpovidajici hledanemu retezci + doplni vsechny psc
  def hledej_podle_obce(obec_cast)
    # minimalni delka je 2
    casti = obec_cast.split(',')
    obec = casti[0].strip
    cast_obce = casti[1]
    cast_obce.strip! unless cast_obce.blank?

    if obec.length >= 2
      casti_obce_se_vsema_psc = CastObce.select("GROUP_CONCAT(DISTINCT `#{AdresniMisto.table_name}`.`adrp_psc` ORDER BY adrp_psc ASC SEPARATOR ',') AS `psc`")
                                        .select("`#{CastObce.table_name}`.`nazev` AS `nazev_casti_obce`")
                                        .select("`#{CastObce.table_name}`.`kod` AS  `kod_casti_obce`")
                                        .select("`#{Obec.table_name}`.`kod` AS  `kod_obce`")
                                        .select("`#{Obec.table_name}`.`nazev` AS  `nazev_obce`")
                                        .select("`#{Okres.table_name}`.`nazev` AS  `nazev_okresu`")
                                        .joins(:adresni_mista)
                                        .joins(:obec) #puvodne includes
                                        # LEFT JOIN: Praha (obec 554782) ma okres_kod NULL (lezi pres 10 okresu),
                                        # INNER JOIN by vsechny radky Prahy zahodil.
                                        .joins("LEFT OUTER JOIN `#{Okres.table_name}` ON `#{Okres.table_name}`.`kod` = `#{Obec.table_name}`.`okres_kod`")
                                        .where(["(`#{Obec.table_name}`.`nazev` LIKE ? OR `#{CastObce.table_name}`.`nazev` LIKE ? )", obec + '%', obec + '%'])
      unless cast_obce.blank?
        casti_obce_se_vsema_psc = casti_obce_se_vsema_psc.where(["( `#{CastObce.table_name}`.`nazev` LIKE ? ) ", cast_obce + '%'])
      end
      casti_obce_se_vsema_psc = casti_obce_se_vsema_psc.order("`#{Obec.table_name}`.`nazev`")
      casti_obce_se_vsema_psc = casti_obce_se_vsema_psc.order("`#{CastObce.table_name}`.`nazev`")
      casti_obce_se_vsema_psc = casti_obce_se_vsema_psc.group("`#{CastObce.table_name}`.`kod`")

      if cast_obce.blank?
        jen_obce = Obec.select("`#{Obec.table_name}`.`nazev` AS `nazev_obce`")
                       .select("`#{Okres.table_name}`.`nazev` AS  `nazev_okresu`")
                       .select("`#{Obec.table_name}`.`kod` AS  `kod_obce`")
                       .select("`#{Okres.table_name}`.`nazev` AS  `nazev_okresu`")
                       .select('NULL AS `kod_casti_obce`')
                       .select('NULL AS `nazev_casti_obce`')
                       .select('NULL AS `psc`')
                       # LEFT JOIN: Praha ma okres_kod NULL, INNER JOIN by Prahu vynechal.
                       .left_outer_joins(:okres)
                       .where("`#{Obec.table_name}`.`nazev` LIKE ? ", obec + '%')
      else
        jen_obce = []
      end
      vysledek = jen_obce + casti_obce_se_vsema_psc
    else
      return []
    end
    vysledek
  end

  #hotovo - vraci seznam vsech ulic ve vsech castech obce ve kterych zasahuje
  def hledej_podle_ulice(ulice, obec_kod)
    #casti_obce_s_ulicemi = Ulice.joins(:cast_obce).where(["`#{Ulice.table_name}`.nazev LIKE ? ", ulice + "%"])
    #.includes(:cast_obce).group(:cobce_kod)
    #.where(:obec_kod =>  obec_kod)
    #casti_obce_s_ulicemi = CastObce #.select("`#{Ulice.table_name}`.*, `co`.`nazev` AS `conazev`")
    #.joins(:adresni_mista)
    #.joins(:stavebni_objekty)
    #.joins(:ulice)
    #.where("#{Ulice.table_name}.nazev LIKE ? ", ulice + "%")
    #.where("#{Ulice.table_name}.obec_kod" => obec_kod)
    #.group("`#{StavebniObjekt.table_name}`.`cobce_kod`")

    ulice = Ulice.select("`#{CastObce.table_name}`.`nazev` AS `nazev_casti_obce`")
                 .select("`#{CastObce.table_name}`.`kod` AS  `kod_casti_obce`")
                 .select("`#{Ulice.table_name}`.`kod` AS  `kod_ulice`")
                 .select("`#{Ulice.table_name}`.`nazev` AS  `nazev_ulice`")
                 .joins(:cast_obce)
                 .where("#{Ulice.table_name}.nazev LIKE ? ", ulice + '%')
                 .where("#{Ulice.table_name}.obec_kod" => obec_kod)
                 .group(:cobce_kod)
                 .group("`#{Ulice.table_name}`.`kod`")
                 .order("`#{Ulice.table_name}`.`nazev`")
    #.includes(:cast_obce)
    ulice
    #.joins("INNER JOIN rn_adresni_misto am ON am.ulice_kod = rn_ulice.kod")
    #.joins("INNER JOIN rn_stavebni_objekt so ON so.kod = am.stavobj_kod")
    #.joins("INNER JOIN rn_cast_obce co ON co.kod = so.cobce_kod")
    #.joins("INNER JOIN rn_obec obec ON obec.kod = co.obec_kod")
    #.joins("INNER JOIN rn_ulice ON obec.kod = ulice.obec_kod")
  end

  #hotovo -prepsano, nevyzkouseno
  def hledej_podle_cisla(cislo, kod, typ)
    cislo = cislo.to_s
    evidencni = cislo.include? 'e' #pokud hledane cislo obsahuje 'e' hledat jen evidencni cisla
    cislo.gsub!(/e/, '') if evidencni
    if kod.blank?
      []
    elsif typ == AC_CISLO_POPISNE_CAST_OBCE
      #typ_kodu = CastObce.where(:kod => kod) #podle cisla kodu zjistime co je to za kod - jestli casti obce nebo obce
      #if typ_kodu.first.to_s.include? CastObce.name
      adresni_misto_cisla = AdresniMisto.select("CONCAT(IFNULL(`#{AdresniMisto.table_name}`.`cislo_orientacni_hodnota`,''), IFNULL(`#{AdresniMisto.table_name}`.`cislo_orientacni_pismeno`,'')) AS `cislo_orientacni`")
                                        .select("`#{Ulice.table_name}`.`nazev` AS `nazev_ulice`")
                                        .select("IF(`#{StavebniObjekt.table_name}`.`typ_kod` = 2, CONCAT(`#{AdresniMisto.table_name}`.`cislo_domovni`,'e'),`#{AdresniMisto.table_name}`.`cislo_domovni`) AS `cislo_popisne`")
                                        .select("`#{AdresniMisto.table_name}`.`kod` AS `kod_adresy`")
                                        .joins(:cast_obce)
                                        .joins("LEFT JOIN `#{Ulice.table_name}` ON `#{AdresniMisto.table_name}`.`ulice_kod` = `#{Ulice.table_name}`.`kod`")
                                        .where("#{AdresniMisto.table_name}.cislo_domovni LIKE ? OR #{AdresniMisto.table_name}.cislo_orientacni_hodnota LIKE ? ", cislo.to_s + '%', cislo.to_s + '%')
                                        .where("#{CastObce.table_name}.kod" => kod)
        if evidencni #hledame pouze pokud uzivatel napise do cisla 'e' ze chce cislo evidencni
          adresni_misto_cisla = adresni_misto_cisla.where("#{StavebniObjekt.table_name}.typ_kod = 2")
        end
        adresni_misto_cisla
    else
      adresni_misto_cisla = AdresniMisto.select("`#{Ulice.table_name}`.`nazev` AS `nazev_ulice`")
                                        .select("IF(`#{StavebniObjekt.table_name}`.`typ_kod` = 2, CONCAT(IFNULL(`#{AdresniMisto.table_name}`.`cislo_orientacni_hodnota`,''), IFNULL(`#{AdresniMisto.table_name}`.`cislo_orientacni_pismeno`,''),'e'), CONCAT(IFNULL(`#{AdresniMisto.table_name}`.`cislo_orientacni_hodnota`,''), IFNULL(`#{AdresniMisto.table_name}`.`cislo_orientacni_pismeno`,''))) AS `cislo_orientacni`")
                                        .select("`#{AdresniMisto.table_name}`.`cislo_domovni` AS `cislo_popisne`")
                                        .select("`#{AdresniMisto.table_name}`.`kod` AS `kod_adresy`")
                                        .joins(:ulice)
                                        .joins(:stavebni_objekt)
                                        .where("#{AdresniMisto.table_name}.cislo_domovni LIKE ? OR #{AdresniMisto.table_name}.cislo_orientacni_hodnota LIKE ? ", cislo.to_s + '%', cislo.to_s + '%')
                                        .where("#{Ulice.table_name}.kod = ?", kod)
        if evidencni #hledame pouze pokud uzivatel napise do cisla 'e' ze chce cislo evidencni
          adresni_misto_cisla = adresni_misto_cisla.where("#{StavebniObjekt.table_name}.typ_kod = 2 ")
        end
        #.includes(:ulice)
        adresni_misto_cisla
        #else
        #  []
    end
  end
end
