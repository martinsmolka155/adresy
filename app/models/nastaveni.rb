class NastaveniStorage < ApplicationRecord;
  self.table_name = 'nastaveni';
end;
class Nastaveni

  def self.data_dir; './data/' end #defaultní složka, kam se ukládají soubory potřebné pro aplikaci

  class Aktualizace
    def self.dir; Nastaveni.data_dir + 'aktualizace/' end #složka pro stáhnuté nezpracované soubory

    # Delay between consecutive CUZK download requests (seconds).
    # CUZK historically enforced ~1000 req/h (= min 3.6 s/req); 4 s gives 900 req/h with headroom.
    # Override at runtime via RUIAN_DOWNLOAD_DELAY env var (Float).
    REQUEST_DELAY_SECONDS = ENV.fetch('RUIAN_DOWNLOAD_DELAY', 4.0).to_f
    def self.historie_dir; Nastaveni::Aktualizace.dir + 'historie/' end #složka stáhnutých a zpracovaných souborů
    def self.ignore_list;
      {
          'global' => [:marshal_dump=, :nespravne_udaje=],
          Typ::Hlavicka.name => [:metadata=, :platnost_dat_k=],
          Typ::Obec.name => [:nuts_lau=],
          # rn_orp nema okres sloupec (ORP patri pod VUSC/kraj, ne okres) — VFR ten element
          # presto posila, takze ho vedome ignorujeme misto 410x spolknuteho NoMethodError.
          Typ::Orp.name => [:okres=],
          Typ::ZpusobOchranyPozemku.name => [:typ_ochrany_kod=],
          Typ::ZpusobOchranyObjektu.name => [:typ_ochrany_kod=]
      };
    end #mapa elementů pro jednotlivé třídy, které se budou ignorovat

    class Xml
      def self.true; 'A' end #defaultní hodnota true ve XML datech
    end

    class ZaniklePrvky
      def self.prevodnik;
        {
            'ST' => Typ::Stat,
            'RS' => Typ::RegionSoudrznosti,
            'KR' => Typ::Kraj,
            'VC' => Typ::Vusc,
            'OK' => Typ::Okres,
            'OP' => Typ::Orp,
            'PU' => Typ::Pou,
            'OB' => Typ::Obec,
            'SP' => Typ::SpravniObvod,
            'MP' => Typ::Mop,
            'MC' => Typ::Momc,
            'CO' => Typ::CastObce,
            'KU' => Typ::KatastralniUzemi,
            'ZJ' => Typ::Zsj,
            'UL' => Typ::Ulice,
            'PA' => Typ::Parcela,
            'SO' => Typ::StavebniObjekt,
            'AD' => Typ::AdresniMisto
        }
      end #převodník kódů prvků na modely, použito pro zaniklé prvky
    end
    class VymennyFormat
      class PlatnostUdaju
        def self.platne; 'S' end
        def self.historicke; 'H' end
      end

      class CasovyRozsah
        def self.prirustky; 'Z' end
        def self.uplna_kopie; 'U' end
      end

      class UzemniPrvky
        def self.stat; 'ST' end
        def self.obec; 'OB' end
      end

      class DatovaSada
        def self.zakladni; 'Z' end
        def self.kompletni; 'K' end
      end

      class VyberZUdaju
        def self.zakladni_udaje; 'Z' end
        def self.generalni_hranice; 'G' end
        def self.originalni_hranice; 'H' end
        def self.vlajky_a_znaky; 'O' end
      end

      def self.host; 'vdp.cuzk.cz' end
      def self.path; '/vdp/ruian/vymennyformat/seznamlinku' end
      def self.defaultni_parametry;
        {
            'vf.pu' => Nastaveni::Aktualizace::VymennyFormat::PlatnostUdaju.platne, # platnost udaju
            'vf.cr' => Nastaveni::Aktualizace::VymennyFormat::CasovyRozsah.prirustky, # casovy rozsah
            'vf.pd' => nil, # datum od kdy chceme rozdilovky
            'vf.up' => Nastaveni::Aktualizace::VymennyFormat::UzemniPrvky.stat, # uzemni prvky
            'vf.ds' => Nastaveni::Aktualizace::VymennyFormat::DatovaSada.zakladni, # datova sada
            'vf.vu' => nil, # vyber z udaju
            'vf.uo' => 'A',
            '_vf.vu' => 'on',
            '_vf.pu' => 'on',
            'search' => 'Vyhledat'
        }
      end
    end
  end

  # ObjectSpace.each_object(Class).each { |i|
  #   if !i.frozen? && (i.parents.include?(self) || i == self)
  #     i.methods(false).each { |method|
  #       overide = NastaveniStorage.where(:key => "#{i.name}.#{method}", :active => 1)
  #       eval "def (#{i}).#{method}(*params)\n #{overide.value}\n end" unless overide.blank?
  #     }
  #   end
  # }
end