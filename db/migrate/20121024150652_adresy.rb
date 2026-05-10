#encoding: utf-8
class Adresy < ActiveRecord::Migration
  def self.up
    create_table :nastaveni do |t|
      t.column :key, :string, :null => false
      t.column :value, :text, :null => false
      t.column :active, :boolean, :null => false, :default => 1
    end
    add_index :nastaveni, :key

    create_table :sessions do |t|
      t.column :session_id, :string, :null => false
      t.column :data,       :text
      t.timestamps
    end
    add_index :sessions, :session_id
    add_index :sessions, :updated_at
    add_index :sessions, :created_at

    create_table "rn_adresni_misto", :id => false, :force => true do |t|
      t.integer "kod"
      t.boolean "nespravny",                              :null => true
      t.integer "adrp_psc",                               :null => true
      t.integer "ulice_kod",                              :null => true
      t.integer "stavobj_kod",                            :null => true
      t.integer "cislo_domovni",                          :null => true
      t.integer "cislo_orientacni_hodnota",               :null => true
      t.string  "cislo_orientacni_pismeno", :limit => 1,  :null => true
      t.integer "id_trans_ruian",           :limit => 8,  :null => true
      t.date    "plati_od",                               :null => true
      t.boolean "zmena_grafiky",                          :null => true
      t.integer "nz_id_globalni",           :limit => 8,  :null => true
      t.integer "definicni_bod_x",                        :null => true
      t.integer "definicni_bod_y",                        :null => true
    end

    execute "ALTER TABLE `rn_adresni_misto` ADD PRIMARY KEY (`kod`);"

    create_table "rn_bonit_dily_parcel", :id => false, :force => true do |t|
      t.integer "parcela_id",     :limit => 8,  :null => true
      t.integer "bpej_kod",                     :null => true
      t.integer "vymera",                       :null => true
      t.integer "id_trans_ruian", :limit => 8,  :null => true
      t.integer "rizeni_id",      :limit => 8,  :null => true
    end

    execute "ALTER TABLE `rn_bonit_dily_parcel` ADD PRIMARY KEY (`parcela_id`, `bpej_kod`);"

    create_table "rn_cast_obce", :id => false, :force => true do |t|
      t.integer "kod"
      t.string  "nazev",           :limit => 48, :null => true
      t.boolean "nespravny",                     :null => true
      t.integer "obec_kod",                      :null => true
      t.string  "mluv_char_pad_2", :limit => 48
      t.string  "mluv_char_pad_3", :limit => 48
      t.string  "mluv_char_pad_4", :limit => 48
      t.string  "mluv_char_pad_5", :limit => 48
      t.string  "mluv_char_pad_6", :limit => 48
      t.string  "mluv_char_pad_7", :limit => 48
      t.integer "id_trans_ruian",  :limit => 8,  :null => true
      t.boolean "zmena_grafiky",                 :null => true
      t.date    "plati_od",                      :null => true
      t.integer "nz_id_globalni",  :limit => 8,  :null => true
      t.integer "definicni_bod_x",               :null => true
      t.integer "definicni_bod_y",               :null => true
    end

    execute "ALTER TABLE `rn_cast_obce` ADD PRIMARY KEY (`kod`);"

    create_table "rn_detailni_tea", :id => false, :force => true do |t|
      t.integer "kod"
      t.integer "stavobj_kod",                        :null => true
      t.boolean "nespravny",                          :null => true
      t.integer "pocet_bytu",                         :null => true
      t.integer "pocet_podlazi",                      :null => true
      t.integer "druh_konstrukce_kod",                :null => true
      t.integer "pripoj_kanal_sit_kod",               :null => true
      t.integer "pripoj_plyn_kod",                    :null => true
      t.integer "pripoj_vodovod_kod",                 :null => true
      t.boolean "pripoj_el_energie",                  :null => true
      t.integer "zpusob_vytapeni_kod",                :null => true
      t.integer "id_trans_ruian",       :limit => 8,  :null => true
      t.date    "plati_od",                           :null => true
      t.integer "nz_id_globalni",       :limit => 8,  :null => true
    end

    execute "ALTER TABLE `rn_detailni_tea` ADD PRIMARY KEY (`kod`);"

    create_table "rn_detailni_tea_ad", :id => false, :force => true do |t|
      t.integer "dettean_kod",                :null => true
      t.integer "adr_misto_kod",              :null => true
    end

    execute "ALTER TABLE `rn_detailni_tea_ad` ADD PRIMARY KEY (`dettean_kod`, `adr_misto_kod`);"

    create_table "rn_katastralni_uzemi", :id => false, :force => true do |t|
      t.integer "kod"
      t.string  "nazev",             :limit => 48, :null => true
      t.boolean "nespravny",                       :null => true
      t.integer "obec_kod",                        :null => true
      t.boolean "ma_dkm",                          :null => true
      t.string  "mluv_char_pad_2",   :limit => 48
      t.string  "mluv_char_pad_3",   :limit => 48
      t.string  "mluv_char_pad_4",   :limit => 48
      t.string  "mluv_char_pad_5",   :limit => 48
      t.string  "mluv_char_pad_6",   :limit => 48
      t.string  "mluv_char_pad_7",   :limit => 48
      t.integer "rizeni_id",         :limit => 8,  :null => true
      t.date    "plati_od",                        :null => true
      t.integer "nz_id_globalni",    :limit => 8,  :null => true
      t.integer "id_trans_ruian",    :limit => 8,  :null => true
      t.integer "definicni_bod_x",                 :null => true
      t.integer "definicni_bod_y",                 :null => true
    end

    execute "ALTER TABLE `rn_katastralni_uzemi` ADD PRIMARY KEY (`kod`);"

    create_table "rn_kraj", :id => false, :force => true do |t|
      t.integer "kod"
      t.string  "nazev",          :limit => 32, :null => true
      t.boolean "nespravny",                    :null => true
      t.integer "stat_kod",                     :null => true
      t.integer "id_trans_ruian", :limit => 8,  :null => true
      t.date    "plati_od",                     :null => true
      t.integer "nz_id_globalni", :limit => 8,  :null => true
      t.boolean "zmena_grafiky",                :null => true
      t.integer "definicni_bod_x",              :null => true
      t.integer "definicni_bod_y",              :null => true
    end

    execute "ALTER TABLE `rn_kraj` ADD PRIMARY KEY (`kod`);"

    create_table "rn_momc", :id => false, :force => true do |t|
      t.integer "kod"
      t.string  "nazev",           :limit => 48,   :null => true
      t.boolean "nespravny",                       :null => true
      t.integer "obec_kod",                        :null => true
      t.integer "mop_kod",                         :null => true
      t.integer "spravobv_kod",                    :null => true
      t.string  "mluv_char_pad_2", :limit => 48
      t.string  "mluv_char_pad_3", :limit => 48
      t.string  "mluv_char_pad_4", :limit => 48
      t.string  "mluv_char_pad_5", :limit => 48
      t.string  "mluv_char_pad_6", :limit => 48
      t.string  "mluv_char_pad_7", :limit => 48
      t.boolean "zmena_grafiky",                   :null => true
      t.string  "vlajka_text",     :limit => 4000, :null => true
      t.binary  "vlajka_obrazek"
      t.string  "znak_text",       :limit => 4000, :null => true
      t.binary  "znak_obrazek"
      t.integer "id_trans_ruian",  :limit => 8,    :null => true
      t.date    "plati_od",                        :null => true
      t.integer "nz_id_globalni",  :limit => 8,    :null => true
      t.integer "definicni_bod_x",                 :null => true
      t.integer "definicni_bod_y",                 :null => true
    end

    execute "ALTER TABLE `rn_momc` ADD PRIMARY KEY (`kod`);"

    create_table "rn_mop", :id => false, :force => true do |t|
      t.integer "kod"
      t.string  "nazev",          :limit => 32, :null => true
      t.boolean "nespravny",                    :null => true
      t.integer "obec_kod",                     :null => true
      t.integer "id_trans_ruian", :limit => 8,  :null => true
      t.date    "plati_od",                     :null => true
      t.integer "nz_id_globalni", :limit => 8,  :null => true
      t.boolean "zmena_grafiky",                :null => true
      t.integer "definicni_bod_x",              :null => true
      t.integer "definicni_bod_y",              :null => true
    end

    execute "ALTER TABLE `rn_mop` ADD PRIMARY KEY (`kod`);"

    create_table "rn_obec", :id => false, :force => true do |t|
      t.integer "kod"
      t.string  "nazev",                 :limit => 48,   :null => true
      t.boolean "nespravny",                             :null => true
      t.integer "okres_kod",                             :null => true
      t.integer "pou_kod",                               :null => true
      t.string  "mluv_char_pad_2",       :limit => 48
      t.string  "mluv_char_pad_3",       :limit => 48
      t.string  "mluv_char_pad_4",       :limit => 48
      t.string  "mluv_char_pad_5",       :limit => 48
      t.string  "mluv_char_pad_6",       :limit => 48
      t.string  "mluv_char_pad_7",       :limit => 48
      t.boolean "zmena_grafiky",                         :null => true
      t.integer "cleneni_sm_rozsah_kod"
      t.integer "cleneni_sm_typ_kod"
      t.integer "status_kod",                            :null => true
      t.string  "vlajka_text",           :limit => 4000, :null => true
      t.binary  "vlajka_obrazek"
      t.string  "znak_text",             :limit => 4000, :null => true
      t.binary  "znak_obrazek"
      t.integer "id_trans_ruian",        :limit => 8,    :null => true
      t.date    "plati_od",                              :null => true
      t.integer "nz_id_globalni",        :limit => 8,    :null => true
      t.integer "definicni_bod_x",                       :null => true
      t.integer "definicni_bod_y",                       :null => true
    end

    execute "ALTER TABLE `rn_obec` ADD PRIMARY KEY (`kod`);"

    create_table "rn_okres", :id => false, :force => true do |t|
      t.integer "kod"
      t.string  "nazev",          :limit => 32, :null => true
      t.boolean "nespravny",                    :null => true
      t.integer "vusc_kod",                     :null => true
      t.integer "kraj_kod",                     :null => true
      t.integer "id_trans_ruian", :limit => 8,  :null => true
      t.string  "nuts_lau",       :limit => 6,  :null => true
      t.date    "plati_od",                     :null => true
      t.integer "nz_id_globalni", :limit => 8,  :null => true
      t.boolean "zmena_grafiky",                :null => true
      t.integer "definicni_bod_x",              :null => true
      t.integer "definicni_bod_y",              :null => true
    end

    execute "ALTER TABLE `rn_okres` ADD PRIMARY KEY (`kod`);"

    create_table "rn_orp", :id => false, :force => true do |t|
      t.integer "kod"
      t.string  "nazev",            :limit => 48, :null => true
      t.boolean "nespravny",                      :null => true
      t.integer "vusc_kod",                       :null => true
      t.integer "spravni_obec_kod",               :null => true
      t.integer "id_trans_ruian",   :limit => 8,  :null => true
      t.date    "plati_od",                       :null => true
      t.integer "nz_id_globalni",   :limit => 8,  :null => true
      t.boolean "zmena_grafiky",                  :null => true
      t.integer "definicni_bod_x",                :null => true
      t.integer "definicni_bod_y",                :null => true
    end

    execute "ALTER TABLE `rn_orp` ADD PRIMARY KEY (`kod`);"

    create_table "rn_parcela", :id => false, :force => true do |t|
      t.integer "id",                 :limit => 8
      t.boolean "nespravny",                        :null => true
      t.integer "katuz_kod",                        :null => true
      t.integer "druh_pozemku_kod",                 :null => true
      t.integer "druh_cislovani_kod",               :null => true
      t.integer "kmenove_cislo",                    :null => true
      t.integer "poddeleni_cisla",                  :null => true
      t.integer "vymera_parcely",     :limit => 8,  :null => true
      t.integer "id_trans_ruian",     :limit => 8,  :null => true
      t.integer "zpusob_vyu_poz_kod",               :null => true
      t.integer "rizeni_id",          :limit => 8,  :null => true
      t.date    "plati_od",                         :null => true
      t.integer "definicni_bod_x",                  :null => true
      t.integer "definicni_bod_y",                  :null => true
    end

    execute "ALTER TABLE `rn_parcela` ADD PRIMARY KEY (`id`);"

    create_table "rn_pou", :id => false, :force => true do |t|
      t.integer "kod"
      t.string  "nazev",            :limit => 48, :null => true
      t.boolean "nespravny",                      :null => true
      t.integer "orp_kod",                        :null => true
      t.integer "spravni_obec_kod",               :null => true
      t.integer "id_trans_ruian",   :limit => 8,  :null => true
      t.date    "plati_od",                       :null => true
      t.integer "nz_id_globalni",   :limit => 8,  :null => true
      t.boolean "zmena_grafiky",                  :null => true
      t.integer "definicni_bod_x",                :null => true
      t.integer "definicni_bod_y",                :null => true
    end

    execute "ALTER TABLE `rn_pou` ADD PRIMARY KEY (`kod`);"

    create_table "rn_region_soudrznosti", :id => false, :force => true do |t|
      t.integer "kod"
      t.string  "nazev",          :limit => 32, :null => true
      t.boolean "nespravny",                    :null => true
      t.integer "stat_kod",                     :null => true
      t.integer "id_trans_ruian", :limit => 8,  :null => true
      t.string  "nuts_lau",       :limit => 6,  :null => true
      t.date    "plati_od",                     :null => true
      t.integer "nz_id_globalni", :limit => 8,  :null => true
      t.boolean "zmena_grafiky",                :null => true
      t.integer "definicni_bod_x",              :null => true
      t.integer "definicni_bod_y",              :null => true
    end

    execute "ALTER TABLE `rn_region_soudrznosti` ADD PRIMARY KEY (`kod`);"

    create_table "rn_spravni_obvod", :id => false, :force => true do |t|
      t.integer "kod"
      t.string  "nazev",            :limit => 32, :null => true
      t.boolean "nespravny",                      :null => true
      t.integer "obec_kod",                       :null => true
      t.integer "spravni_momc_kod",               :null => true
      t.integer "id_trans_ruian",   :limit => 8,  :null => true
      t.date    "plati_od",                       :null => true
      t.integer "nz_id_globalni",   :limit => 8,  :null => true
      t.boolean "zmena_grafiky",                  :null => true
      t.integer "definicni_bod_x",                :null => true
      t.integer "definicni_bod_y",                :null => true
    end

    execute "ALTER TABLE `rn_spravni_obvod` ADD PRIMARY KEY (`kod`);"

    create_table "rn_stat", :id => false, :force => true do |t|
      t.integer "kod"
      t.string  "nazev",          :limit => 32, :null => true
      t.boolean "nespravny",                    :null => true
      t.integer "id_trans_ruian", :limit => 8,  :null => true
      t.string  "nuts_lau",       :limit => 6,  :null => true
      t.date    "plati_od",                     :null => true
      t.integer "nz_id_globalni", :limit => 8,  :null => true
      t.boolean "zmena_grafiky",                :null => true
      t.integer "definicni_bod_x",              :null => true
      t.integer "definicni_bod_y",              :null => true
    end

    execute "ALTER TABLE `rn_stat` ADD PRIMARY KEY (`kod`);"

    create_table "rn_stavebni_objekt", :id => false, :force => true do |t|
      t.integer "kod"
      t.boolean "nespravny",                              :null => true
      t.integer "identifikacni_parcela_id", :limit => 8,  :null => true
      t.integer "momc_kod",                               :null => true
      t.integer "cobce_kod",                              :null => true
      t.integer "budova_id",                :limit => 8,  :null => true
      t.date    "dokonceni",                              :null => true
      t.integer "je_vytah_kod",                           :null => true
      t.boolean "zmena_grafiky",                          :null => true
      t.integer "druh_konstrukce_kod",                    :null => true
      t.boolean "zmena_detailu",                          :null => true
      t.integer "obestaveny_prostor",                     :null => true
      t.integer "pocet_bytu",                             :null => true
      t.integer "pocet_podlazi",                          :null => true
      t.integer "podlahova_plocha",                       :null => true
      t.boolean "pripoj_el_energie",                      :null => true
      t.integer "pripoj_kanal_sit_kod",                   :null => true
      t.integer "pripoj_plyn_kod",                        :null => true
      t.integer "pripoj_vodovod_kod",                     :null => true
      t.integer "typ_kod",                                :null => true
      t.integer "zastavena_plocha",                       :null => true
      t.integer "zpusob_vytapeni_kod",                    :null => true
      t.integer "zpusob_vyuziti_kod",                     :null => true
      t.integer "id_trans_ruian",           :limit => 8,  :null => true
      t.date    "plati_od",                               :null => true
      t.integer "nz_id_globalni",           :limit => 8,  :null => true
      t.integer "definicni_bod_x",                        :null => true
      t.integer "definicni_bod_y",                        :null => true
    end

    execute "ALTER TABLE `rn_stavebni_objekt` ADD PRIMARY KEY (`kod`);"

    create_table "rn_stavebni_objekt_cd", :id => false, :force => true do |t|
      t.integer "kod"
      t.integer "cislo_domovni",               :null => true
      t.integer "cobce_kod",                   :null => true
    end

    execute "ALTER TABLE `rn_stavebni_objekt_cd` ADD PRIMARY KEY (`kod`, `cislo_domovni`);"

    create_table "rn_ulice", :id => false, :force => true do |t|
      t.integer "kod"
      t.string  "nazev",          :limit => 48, :null => true
      t.boolean "nespravny",                    :null => true
      t.integer "obec_kod",                     :null => true
      t.integer "id_trans_ruian", :limit => 8,  :null => true
      t.date    "plati_od",                     :null => true
      t.integer "nz_id_globalni", :limit => 8,  :null => true
      t.boolean "zmena_grafiky",                :null => true
    end

    execute "ALTER TABLE `rn_ulice` ADD PRIMARY KEY (`kod`);"

    create_table "rn_vusc", :id => false, :force => true do |t|
      t.integer "kod"
      t.string  "nazev",          :limit => 32, :null => true
      t.boolean "nespravny",                    :null => true
      t.integer "regsoudr_kod",                 :null => true
      t.integer "id_trans_ruian", :limit => 8,  :null => true
      t.string  "nuts_lau",       :limit => 6,  :null => true
      t.date    "plati_od",                     :null => true
      t.integer "nz_id_globalni", :limit => 8,  :null => true
      t.boolean "zmena_grafiky",                :null => true
      t.integer "definicni_bod_x",              :null => true
      t.integer "definicni_bod_y",              :null => true
    end

    execute "ALTER TABLE `rn_vusc` ADD PRIMARY KEY (`kod`);"

    create_table "rn_zpusob_ochrany_objektu", :id => false, :force => true do |t|
      t.integer "stavobj_kod",                      :null => true
      t.integer "zpusob_ochrany_kod",               :null => true
      t.integer "id_trans_ruian",     :limit => 8,  :null => true
      t.integer "rizeni_id",          :limit => 8,  :null => true
    end

    execute "ALTER TABLE `rn_zpusob_ochrany_objektu` ADD PRIMARY KEY (`stavobj_kod`, `zpusob_ochrany_kod`);"

    create_table "rn_zpusob_ochrany_pozemku", :id => false, :force => true do |t|
      t.integer "zpusob_ochrany_kod",               :null => true
      t.integer "parcela_id",         :limit => 8,  :null => true
      t.integer "id_trans_ruian",     :limit => 8,  :null => true
      t.integer "rizeni_id",          :limit => 8,  :null => true
    end

    execute "ALTER TABLE `rn_zpusob_ochrany_pozemku` ADD PRIMARY KEY (`parcela_id`, `zpusob_ochrany_kod`);"

    create_table "rn_zsj", :id => false, :force => true do |t|
      t.integer "kod"
      t.string  "nazev",             :limit => 48, :null => true
      t.boolean "nespravny",                       :null => true
      t.integer "katuz_kod",                       :null => true
      t.integer "charakter_zsj_kod",               :null => true
      t.string  "mluv_char_pad_2",   :limit => 48
      t.string  "mluv_char_pad_3",   :limit => 48
      t.string  "mluv_char_pad_4",   :limit => 48
      t.string  "mluv_char_pad_5",   :limit => 48
      t.string  "mluv_char_pad_6",   :limit => 48
      t.string  "mluv_char_pad_7",   :limit => 48
      t.integer "vymera",            :limit => 8,  :null => true
      t.date    "plati_od",                        :null => true
      t.boolean "zmena_grafiky",                   :null => true
      t.integer "nz_id_globalni",    :limit => 8,  :null => true
      t.integer "id_trans_ruian",    :limit => 8,  :null => true
      t.integer "definicni_bod_x",                 :null => true
      t.integer "definicni_bod_y",                 :null => true
    end

    execute "ALTER TABLE `rn_zsj` ADD PRIMARY KEY (`kod`);"

    create_table "rn_hlavicka", :force => true do |t|
      t.string   "typ_zaznamu",      :limit => 20,                  :null => false
      t.string   "typ_davky",        :limit => 20,                  :null => false
      t.string   "typ_souboru",      :limit => 7,                   :null => false
      t.datetime "datum",                                           :null => false
      t.integer  "transakce_od"
      t.integer  "transakce_do"
      t.string   "predchozi_soubor", :limit => 50
      t.string   "nynejsi_soubor",   :limit => 50
      t.string   "plny_soubor",      :limit => 50
      t.decimal  "verze_vfr",        :precision => 17, :scale => 2, :null => false
    end

    create_table "rn_transakce", :force => true do |t|
      t.datetime "zapsano",          :null => false
    end

    Index.up
  end

  def self.down
    drop_table :nastaveni
    drop_table :sessions
    drop_table "rn_adresni_misto"
    drop_table "rn_bonit_dily_parcel"
    drop_table "rn_cast_obce"
    drop_table "rn_detailni_tea"
    drop_table "rn_detailni_tea_ad"
    drop_table "rn_katastralni_uzemi"
    drop_table "rn_kraj"
    drop_table "rn_momc"
    drop_table "rn_mop"
    drop_table "rn_obec"
    drop_table "rn_okres"
    drop_table "rn_orp"
    drop_table "rn_parcela"
    drop_table "rn_pou"
    drop_table "rn_region_soudrznosti"
    drop_table "rn_spravni_obvod"
    drop_table "rn_stat"
    drop_table "rn_stavebni_objekt"
    drop_table "rn_stavebni_objekt_cd"
    drop_table "rn_ulice"
    drop_table "rn_vusc"
    drop_table "rn_zpusob_ochrany_objektu"
    drop_table "rn_zpusob_ochrany_pozemku"
    drop_table "rn_zsj"
    drop_table "rn_hlavicka"
    drop_table "rn_transakce"
  end
end
