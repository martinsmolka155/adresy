# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.0].define(version: 2016_10_14_054858) do
  create_table "data_barlogy", id: { type: :integer, unsigned: true }, charset: "utf8mb3", force: :cascade do |t|
    t.string "tabulka", limit: 30
    t.string "jmeno", limit: 120
    t.string "rc", limit: 20
    t.string "adresa", limit: 200
    t.string "smlouva", limit: 20
    t.string "agenda", limit: 50
    t.decimal "stav_nakup", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "stav", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "penale", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "dosplatnosti", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "posplatnosti30", precision: 10, scale: 2, default: "0.0", null: false
    t.date "datum"
    t.integer "rok", default: 0, null: false
    t.date "splatnost"
    t.decimal "cexe", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "cins", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "vymozeno", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "zustatek", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "jistina", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "juu", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "juup", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "uhrazeno", precision: 10, scale: 2, default: "0.0", null: false
    t.string "spis_znacka", limit: 40
    t.date "datum_zahajeni_exe"
    t.date "datum_zahajeni_ins"
    t.date "datum_ukonceni_exe"
    t.date "datum_ukonceni_ins"
    t.date "datum_ins_navrh"
    t.date "datum_ins_upadek"
    t.date "datum_ins_oddluzeni"
    t.decimal "ins_zustatek_oddluz", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "ins_prihlaseno", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "ins_exe_popreno", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "ins_exe_uznano", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "ins_exe_uhrady_odpovoleni", precision: 10, scale: 2, default: "0.0", null: false
    t.date "datum_posl_uhr"
    t.integer "dnu_pospl", default: 0, null: false
    t.boolean "isir_loaded", default: false, null: false
    t.decimal "castka_posl_uhr", precision: 10, scale: 2, default: "0.0", null: false
  end

  create_table "data_barlogy_03", id: { type: :integer, unsigned: true }, charset: "utf8mb3", force: :cascade do |t|
    t.string "tabulka", limit: 30
    t.string "jmeno", limit: 120
    t.string "rc", limit: 20
    t.string "adresa", limit: 200
    t.string "smlouva", limit: 20
    t.string "agenda", limit: 50
    t.decimal "stav_nakup", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "stav", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "penale", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "dosplatnosti", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "posplatnosti30", precision: 10, scale: 2, default: "0.0", null: false
    t.date "datum"
    t.integer "rok", default: 0, null: false
    t.date "splatnost"
    t.decimal "cexe", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "cins", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "vymozeno", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "zustatek", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "jistina", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "juu", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "juup", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "uhrazeno", precision: 10, scale: 2, default: "0.0", null: false
    t.string "spis_znacka", limit: 40
    t.date "datum_zahajeni_exe"
    t.date "datum_zahajeni_ins"
    t.date "datum_ukonceni_exe"
    t.date "datum_ukonceni_ins"
    t.date "datum_ins_navrh"
    t.date "datum_ins_upadek"
    t.date "datum_ins_oddluzeni"
    t.decimal "ins_zustatek_oddluz", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "ins_prihlaseno", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "ins_exe_popreno", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "ins_exe_uznano", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "ins_exe_uhrady_odpovoleni", precision: 10, scale: 2, default: "0.0", null: false
    t.date "datum_posl_uhr"
    t.integer "dnu_pospl", default: 0, null: false
    t.boolean "isir_loaded", default: false, null: false
    t.decimal "castka_posl_uhr", precision: 10, scale: 2, default: "0.0", null: false
  end

  create_table "data_exe2", id: { type: :integer, unsigned: true }, charset: "utf8mb3", force: :cascade do |t|
    t.string "cislo_smlouvy", limit: 16
    t.string "prijmeni", limit: 60
    t.string "jmeno", limit: 60
    t.string "rc", limit: 20
    t.string "prijmeni2", limit: 60
    t.string "jmeno2", limit: 60
    t.string "rc2", limit: 20
    t.date "datum"
    t.decimal "zustatek", precision: 10, scale: 2
    t.string "firma", limit: 30
    t.string "agenda", limit: 60
    t.string "spis_rn", limit: 15
    t.string "spis_exe", limit: 15
    t.date "posl_uhr"
    t.integer "dnu_posl_uhr"
    t.decimal "uhrady_2018_01", precision: 10, scale: 2
    t.decimal "uhrady_2018_02", precision: 10, scale: 2
    t.decimal "uhrady_2018_03", precision: 10, scale: 2
    t.decimal "uhrady_2018_04", precision: 10, scale: 2
    t.decimal "uhrady_2018_05", precision: 10, scale: 2
    t.decimal "uhrady_2018_06", precision: 10, scale: 2
    t.decimal "uhrady_2018_07", precision: 10, scale: 2
    t.decimal "uhrady_2018_08", precision: 10, scale: 2
    t.decimal "uhrady_2018_09", precision: 10, scale: 2
    t.decimal "uhrady_2018_10", precision: 10, scale: 2
    t.decimal "uhrady_2018_11", precision: 10, scale: 2
    t.decimal "uhrady_2018_12", precision: 10, scale: 2
    t.decimal "uhrady_2019_01", precision: 10, scale: 2
    t.decimal "uhrady_2019_02", precision: 10, scale: 2
    t.decimal "uhrady_2019_03", precision: 10, scale: 2
    t.decimal "uhrady_2019_04", precision: 10, scale: 2
    t.decimal "uhrady_2019_05", precision: 10, scale: 2
    t.decimal "uhrady_2018_01_npz", precision: 10, scale: 2
    t.decimal "uhrady_2018_02_npz", precision: 10, scale: 2
    t.decimal "uhrady_2018_03_npz", precision: 10, scale: 2
    t.decimal "uhrady_2018_04_npz", precision: 10, scale: 2
    t.decimal "uhrady_2018_05_npz", precision: 10, scale: 2
    t.decimal "uhrady_2018_06_npz", precision: 10, scale: 2
    t.decimal "uhrady_2018_07_npz", precision: 10, scale: 2
    t.decimal "uhrady_2018_08_npz", precision: 10, scale: 2
    t.decimal "uhrady_2018_09_npz", precision: 10, scale: 2
    t.decimal "uhrady_2018_10_npz", precision: 10, scale: 2
    t.decimal "uhrady_2018_11_npz", precision: 10, scale: 2
    t.decimal "uhrady_2018_12_npz", precision: 10, scale: 2
    t.decimal "uhrady_2019_01_npz", precision: 10, scale: 2
    t.decimal "uhrady_2019_02_npz", precision: 10, scale: 2
    t.decimal "uhrady_2019_03_npz", precision: 10, scale: 2
    t.decimal "uhrady_2019_04_npz", precision: 10, scale: 2
    t.decimal "uhrady_2019_05_npz", precision: 10, scale: 2
  end

  create_table "data_exe_jet", id: { type: :integer, unsigned: true }, charset: "utf8mb3", force: :cascade do |t|
    t.string "rc", limit: 16
    t.string "smlouva", limit: 16
    t.string "prijmeni", limit: 60
    t.string "jmeno", limit: 60
    t.string "ulice", limit: 60
    t.string "cislo", limit: 10
    t.string "psc", limit: 10
    t.string "mesto", limit: 60
    t.string "kulice", limit: 60
    t.string "kcislo", limit: 10
    t.string "kpsc", limit: 10
    t.string "kmesto", limit: 60
    t.string "tel", limit: 30
    t.string "email", limit: 60
    t.date "datum"
    t.date "datumsplatnosti"
    t.decimal "jistina", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "prislusenstvi", precision: 10, scale: 2, default: "0.0", null: false
    t.string "typrozhodnuti", limit: 30
    t.date "datumpravnimoci"
    t.decimal "zustatek_pravnimoc", precision: 10, scale: 2, default: "0.0", null: false
    t.date "datumexe"
    t.string "exeznacka", limit: 16
    t.string "agenda", limit: 40
    t.string "veritel", limit: 30
    t.string "spis_rn", limit: 16
    t.string "spis_exe", limit: 16
    t.decimal "zustatek_celkem", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "zustatek_jicin", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "zustatek_praha", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "zustatek_klatovy", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "zustatek_prerov", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "zustatek_sumperk", precision: 10, scale: 2, default: "0.0", null: false
    t.boolean "duplikace"
    t.decimal "uhrady_2019_05", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "uhrady_2019_04", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "uhrady_2019_03", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "uhrady_2019_02", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "uhrady_2019_01", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "uhrady_2018_12", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "uhrady_2018_11", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "uhrady_2018_10", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "uhrady_2018_09", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "uhrady_2018_08", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "uhrady_2018_07", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "uhrady_2018_06", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "uhrady_2018_05", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "uhrady_2018_04", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "uhrady_2018_03", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "uhrady_2018_02", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "uhrady_2018_01", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "uhrady_2017_12", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "uhrady_2017_11", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "uhrady_2017_10", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "uhrady_2017_09", precision: 10, scale: 2, default: "0.0", null: false
    t.index ["rc"], name: "rc"
    t.index ["smlouva"], name: "smlouva"
  end

  create_table "data_exekuce", id: { type: :integer, unsigned: true }, charset: "utf8mb3", force: :cascade do |t|
    t.string "ex", limit: 20
    t.string "spis", limit: 40
    t.string "nase_cislo", limit: 40
    t.string "opravneny", limit: 250
    t.string "povinny", limit: 250
    t.string "exe", limit: 80
    t.string "rc", limit: 40
    t.string "rc2", limit: 40
    t.string "rc3", limit: 40
    t.string "nas_opravneny", limit: 40
    t.boolean "nase_exe", default: true, null: false
    t.string "nase_rc", limit: 40
    t.string "nase_smlouva", limit: 80
    t.date "nase_datum_smlouvy"
    t.string "povinny_jmeno", limit: 150
    t.string "povinny_prijmeni", limit: 150
    t.index ["ex"], name: "ex"
    t.index ["nas_opravneny"], name: "nas_opravneny"
    t.index ["povinny_jmeno"], name: "povinny_jmeno"
    t.index ["povinny_prijmeni"], name: "povinny_prijmeni"
    t.index ["rc"], name: "rc"
  end

  create_table "insolvence", id: :integer, charset: "utf8mb3", force: :cascade do |t|
    t.string "spisova_znacka", limit: 50, null: false
    t.string "rodne_cislo", limit: 10
    t.date "datum_narozeni"
    t.string "jmeno", limit: 40
    t.string "prijmeni"
    t.string "obec"
    t.string "ulice"
    t.string "cislo", limit: 10
    t.integer "psc"
    t.datetime "cas_zapisu", precision: nil
    t.integer "nas_klient", default: 0, null: false
    t.datetime "cas_prvni_detekce", precision: nil, null: false
    t.datetime "cas_posledni_detekce", precision: nil
    t.integer "ico", default: 0, null: false, unsigned: true
    t.string "id_osoby"
    t.integer "test_nas_klient", default: 0, null: false
    t.index ["ico"], name: "ico"
    t.index ["id_osoby"], name: "index_overovani.insolvence_on_id_osoby"
    t.index ["jmeno"], name: "jmeno"
    t.index ["nas_klient"], name: "nas_klient"
    t.index ["prijmeni"], name: "prijmeni"
    t.index ["rodne_cislo"], name: "rodne_cislo"
    t.index ["spisova_znacka"], name: "index_overovani.insolvence_on_spisova_znacka"
  end

  create_table "nastaveni", id: :integer, charset: "utf8mb3", force: :cascade do |t|
    t.string "key", null: false
    t.text "value", null: false
    t.boolean "active", default: true, null: false
    t.index ["key"], name: "index_nastaveni_on_key"
  end

  create_table "rn_adresni_misto", primary_key: "kod", id: :integer, default: 0, charset: "utf8mb3", force: :cascade do |t|
    t.boolean "nespravny"
    t.integer "adrp_psc"
    t.integer "ulice_kod"
    t.integer "stavobj_kod"
    t.integer "cislo_domovni"
    t.integer "cislo_orientacni_hodnota"
    t.string "cislo_orientacni_pismeno", limit: 1
    t.bigint "id_trans_ruian"
    t.date "plati_od"
    t.boolean "zmena_grafiky"
    t.bigint "nz_id_globalni"
    t.integer "definicni_bod_x"
    t.integer "definicni_bod_y"
    t.integer "vo_kod"
    t.index ["adrp_psc"], name: "adrp_psc"
    t.index ["cislo_domovni"], name: "cislo_domovni"
    t.index ["cislo_orientacni_hodnota"], name: "cislo_orientacni_hodnota"
    t.index ["cislo_orientacni_pismeno"], name: "cislo_orientacni_pismeno"
    t.index ["id_trans_ruian"], name: "id_trans_ruian"
    t.index ["nz_id_globalni"], name: "nz_id_globalni"
    t.index ["plati_od"], name: "plati_od"
    t.index ["stavobj_kod"], name: "stavobj_kod"
    t.index ["ulice_kod"], name: "ulice_kod"
    t.index ["vo_kod"], name: "vo_kod"
  end

  create_table "rn_bonit_dily_parcel", primary_key: ["parcela_id", "bpej_kod"], charset: "utf8mb3", force: :cascade do |t|
    t.bigint "parcela_id", default: 0, null: false
    t.integer "bpej_kod", default: 0, null: false
    t.integer "vymera"
    t.bigint "id_trans_ruian"
    t.bigint "rizeni_id"
    t.index ["bpej_kod"], name: "bpej_kod"
    t.index ["id_trans_ruian"], name: "id_trans_ruian"
  end

  create_table "rn_cast_obce", primary_key: "kod", id: :integer, default: 0, charset: "utf8mb3", force: :cascade do |t|
    t.string "nazev", limit: 48
    t.boolean "nespravny"
    t.integer "obec_kod"
    t.string "mluv_char_pad_2", limit: 48
    t.string "mluv_char_pad_3", limit: 48
    t.string "mluv_char_pad_4", limit: 48
    t.string "mluv_char_pad_5", limit: 48
    t.string "mluv_char_pad_6", limit: 48
    t.string "mluv_char_pad_7", limit: 48
    t.bigint "id_trans_ruian"
    t.boolean "zmena_grafiky"
    t.date "plati_od"
    t.bigint "nz_id_globalni"
    t.integer "definicni_bod_x"
    t.integer "definicni_bod_y"
    t.date "datum_vzniku"
    t.index ["id_trans_ruian"], name: "id_trans_ruian"
    t.index ["nazev"], name: "nazev"
    t.index ["nz_id_globalni"], name: "nz_id_globalni"
    t.index ["obec_kod"], name: "obec_kod"
    t.index ["plati_od"], name: "plati_od"
  end

  create_table "rn_detailni_tea", primary_key: "kod", id: :integer, default: 0, charset: "utf8mb3", force: :cascade do |t|
    t.integer "stavobj_kod"
    t.boolean "nespravny"
    t.integer "pocet_bytu"
    t.integer "pocet_podlazi"
    t.integer "druh_konstrukce_kod"
    t.integer "pripoj_kanal_sit_kod"
    t.integer "pripoj_plyn_kod"
    t.integer "pripoj_vodovod_kod"
    t.boolean "pripoj_el_energie"
    t.integer "zpusob_vytapeni_kod"
    t.bigint "id_trans_ruian"
    t.date "plati_od"
    t.bigint "nz_id_globalni"
    t.index ["druh_konstrukce_kod"], name: "druh_konstrukce_kod"
    t.index ["id_trans_ruian"], name: "id_trans_ruian"
    t.index ["nz_id_globalni"], name: "nz_id_globalni"
    t.index ["plati_od"], name: "plati_od"
    t.index ["pripoj_kanal_sit_kod"], name: "pripoj_kanal_sit_kod"
    t.index ["pripoj_plyn_kod"], name: "pripoj_plyn_kod"
    t.index ["pripoj_vodovod_kod"], name: "pripoj_vodovod_kod"
    t.index ["stavobj_kod"], name: "stavobj_kod"
    t.index ["zpusob_vytapeni_kod"], name: "zpusob_vytapeni_kod"
  end

  create_table "rn_detailni_tea_ad", primary_key: ["dettean_kod", "adr_misto_kod"], charset: "utf8mb3", force: :cascade do |t|
    t.integer "dettean_kod", default: 0, null: false
    t.integer "adr_misto_kod", default: 0, null: false
    t.index ["adr_misto_kod"], name: "adr_misto_kod"
    t.index ["dettean_kod"], name: "dettean_kod"
  end

  create_table "rn_hlavicka", id: :integer, charset: "utf8mb3", force: :cascade do |t|
    t.string "typ_zaznamu", limit: 20, null: false
    t.string "typ_davky", limit: 20, null: false
    t.string "typ_souboru", limit: 7, null: false
    t.datetime "datum", precision: nil, null: false
    t.integer "transakce_od"
    t.integer "transakce_do"
    t.string "predchozi_soubor", limit: 50
    t.string "nynejsi_soubor", limit: 50
    t.string "plny_soubor", limit: 50
    t.decimal "verze_vfr", precision: 17, scale: 2, null: false
    t.index ["datum"], name: "datum"
    t.index ["nynejsi_soubor"], name: "nynejsi_soubor"
    t.index ["predchozi_soubor"], name: "predchozi_soubor"
    t.index ["typ_souboru"], name: "typ_souboru"
  end

  create_table "rn_index_momc_casti_obce", id: false, charset: "utf8mb3", force: :cascade do |t|
    t.integer "momc_kod", default: 0, null: false
    t.integer "cobce_kod", default: 0, null: false
    t.index ["momc_kod"], name: "momc_kod"
  end

  create_table "rn_katastralni_uzemi", primary_key: "kod", id: :integer, default: 0, charset: "utf8mb3", force: :cascade do |t|
    t.string "nazev", limit: 48
    t.boolean "nespravny"
    t.integer "obec_kod"
    t.boolean "ma_dkm"
    t.string "mluv_char_pad_2", limit: 48
    t.string "mluv_char_pad_3", limit: 48
    t.string "mluv_char_pad_4", limit: 48
    t.string "mluv_char_pad_5", limit: 48
    t.string "mluv_char_pad_6", limit: 48
    t.string "mluv_char_pad_7", limit: 48
    t.bigint "rizeni_id"
    t.date "plati_od"
    t.bigint "nz_id_globalni"
    t.bigint "id_trans_ruian"
    t.integer "definicni_bod_x"
    t.integer "definicni_bod_y"
    t.date "datum_vzniku"
    t.index ["id_trans_ruian"], name: "id_trans_ruian"
    t.index ["nazev"], name: "nazev"
    t.index ["nz_id_globalni"], name: "nz_id_globalni"
    t.index ["obec_kod"], name: "obec_kod"
    t.index ["plati_od"], name: "plati_od"
  end

  create_table "rn_kraj", primary_key: "kod", id: :integer, default: 0, charset: "utf8mb3", force: :cascade do |t|
    t.string "nazev", limit: 32
    t.boolean "nespravny"
    t.integer "stat_kod"
    t.bigint "id_trans_ruian"
    t.date "plati_od"
    t.bigint "nz_id_globalni"
    t.boolean "zmena_grafiky"
    t.integer "definicni_bod_x"
    t.integer "definicni_bod_y"
    t.date "datum_vzniku"
    t.index ["id_trans_ruian"], name: "id_trans_ruian"
    t.index ["nazev"], name: "nazev"
    t.index ["nz_id_globalni"], name: "nz_id_globalni"
    t.index ["plati_od"], name: "plati_od"
    t.index ["stat_kod"], name: "stat_kod"
  end

  create_table "rn_momc", primary_key: "kod", id: :integer, default: 0, charset: "utf8mb3", force: :cascade do |t|
    t.string "nazev", limit: 48
    t.boolean "nespravny"
    t.integer "obec_kod"
    t.integer "mop_kod"
    t.integer "spravobv_kod"
    t.string "mluv_char_pad_2", limit: 48
    t.string "mluv_char_pad_3", limit: 48
    t.string "mluv_char_pad_4", limit: 48
    t.string "mluv_char_pad_5", limit: 48
    t.string "mluv_char_pad_6", limit: 48
    t.string "mluv_char_pad_7", limit: 48
    t.boolean "zmena_grafiky"
    t.string "vlajka_text", limit: 4000
    t.binary "vlajka_obrazek"
    t.string "znak_text", limit: 4000
    t.binary "znak_obrazek"
    t.bigint "id_trans_ruian"
    t.date "plati_od"
    t.bigint "nz_id_globalni"
    t.integer "definicni_bod_x"
    t.integer "definicni_bod_y"
    t.date "datum_vzniku"
    t.index ["id_trans_ruian"], name: "id_trans_ruian"
    t.index ["mop_kod"], name: "mop_kod"
    t.index ["nazev"], name: "nazev"
    t.index ["nz_id_globalni"], name: "nz_id_globalni"
    t.index ["obec_kod"], name: "obec_kod"
    t.index ["plati_od"], name: "plati_od"
    t.index ["spravobv_kod"], name: "spravobv_kod"
  end

  create_table "rn_mop", primary_key: "kod", id: :integer, default: 0, charset: "utf8mb3", force: :cascade do |t|
    t.string "nazev", limit: 32
    t.boolean "nespravny"
    t.integer "obec_kod"
    t.bigint "id_trans_ruian"
    t.date "plati_od"
    t.bigint "nz_id_globalni"
    t.boolean "zmena_grafiky"
    t.integer "definicni_bod_x"
    t.integer "definicni_bod_y"
    t.date "datum_vzniku"
    t.index ["id_trans_ruian"], name: "id_trans_ruian"
    t.index ["nazev"], name: "nazev"
    t.index ["nz_id_globalni"], name: "nz_id_globalni"
    t.index ["obec_kod"], name: "obec_kod"
    t.index ["plati_od"], name: "plati_od"
  end

  create_table "rn_obec", primary_key: "kod", id: :integer, default: 0, charset: "utf8mb3", force: :cascade do |t|
    t.string "nazev", limit: 48
    t.boolean "nespravny"
    t.integer "okres_kod"
    t.integer "pou_kod"
    t.string "mluv_char_pad_2", limit: 48
    t.string "mluv_char_pad_3", limit: 48
    t.string "mluv_char_pad_4", limit: 48
    t.string "mluv_char_pad_5", limit: 48
    t.string "mluv_char_pad_6", limit: 48
    t.string "mluv_char_pad_7", limit: 48
    t.boolean "zmena_grafiky"
    t.integer "cleneni_sm_rozsah_kod"
    t.integer "cleneni_sm_typ_kod"
    t.integer "status_kod"
    t.string "vlajka_text", limit: 4000
    t.binary "vlajka_obrazek"
    t.string "znak_text", limit: 4000
    t.binary "znak_obrazek"
    t.bigint "id_trans_ruian"
    t.date "plati_od"
    t.bigint "nz_id_globalni"
    t.integer "definicni_bod_x"
    t.integer "definicni_bod_y"
    t.date "datum_vzniku"
    t.index ["cleneni_sm_rozsah_kod"], name: "cleneni_sm_rozsah_kod"
    t.index ["cleneni_sm_typ_kod"], name: "cleneni_sm_typ_kod"
    t.index ["id_trans_ruian"], name: "id_trans_ruian"
    t.index ["nazev"], name: "nazev"
    t.index ["nz_id_globalni"], name: "nz_id_globalni"
    t.index ["okres_kod"], name: "okres_kod"
    t.index ["plati_od"], name: "plati_od"
    t.index ["pou_kod"], name: "pou_kod"
    t.index ["status_kod"], name: "status_kod"
  end

  create_table "rn_okres", primary_key: "kod", id: :integer, default: 0, charset: "utf8mb3", force: :cascade do |t|
    t.string "nazev", limit: 32
    t.boolean "nespravny"
    t.integer "vusc_kod"
    t.integer "kraj_kod"
    t.bigint "id_trans_ruian"
    t.string "nuts_lau", limit: 6
    t.date "plati_od"
    t.bigint "nz_id_globalni"
    t.boolean "zmena_grafiky"
    t.integer "definicni_bod_x"
    t.integer "definicni_bod_y"
    t.date "datum_vzniku"
    t.index ["id_trans_ruian"], name: "id_trans_ruian"
    t.index ["kraj_kod"], name: "kraj_kod"
    t.index ["nazev"], name: "nazev"
    t.index ["nz_id_globalni"], name: "nz_id_globalni"
    t.index ["plati_od"], name: "plati_od"
    t.index ["vusc_kod"], name: "vusc_kod"
  end

  create_table "rn_orp", primary_key: "kod", id: :integer, default: 0, charset: "utf8mb3", force: :cascade do |t|
    t.string "nazev", limit: 48
    t.boolean "nespravny"
    t.integer "vusc_kod"
    t.integer "spravni_obec_kod"
    t.bigint "id_trans_ruian"
    t.date "plati_od"
    t.bigint "nz_id_globalni"
    t.boolean "zmena_grafiky"
    t.integer "definicni_bod_x"
    t.integer "definicni_bod_y"
    t.date "datum_vzniku"
    t.index ["id_trans_ruian"], name: "id_trans_ruian"
    t.index ["nazev"], name: "nazev"
    t.index ["nz_id_globalni"], name: "nz_id_globalni"
    t.index ["plati_od"], name: "plati_od"
    t.index ["spravni_obec_kod"], name: "spravni_obec_kod"
    t.index ["vusc_kod"], name: "vusc_kod"
  end

  create_table "rn_parcela", id: :bigint, default: 0, charset: "utf8mb3", force: :cascade do |t|
    t.boolean "nespravny"
    t.integer "katuz_kod"
    t.integer "druh_pozemku_kod"
    t.integer "druh_cislovani_kod"
    t.integer "kmenove_cislo"
    t.integer "poddeleni_cisla"
    t.bigint "vymera_parcely"
    t.bigint "id_trans_ruian"
    t.integer "zpusob_vyu_poz_kod"
    t.bigint "rizeni_id"
    t.date "plati_od"
    t.integer "definicni_bod_x"
    t.integer "definicni_bod_y"
    t.index ["druh_cislovani_kod"], name: "druh_cislovani_kod"
    t.index ["druh_pozemku_kod"], name: "druh_pozemku_kod"
    t.index ["id_trans_ruian"], name: "id_trans_ruian"
    t.index ["katuz_kod"], name: "katuz_kod"
    t.index ["plati_od"], name: "plati_od"
    t.index ["zpusob_vyu_poz_kod"], name: "zpusob_vyu_poz_kod"
  end

  create_table "rn_pocet_obyvatel", primary_key: "kod", id: :integer, default: nil, charset: "utf8mb3", force: :cascade do |t|
    t.string "uzemni_celek", limit: 20, null: false
    t.integer "pocet", null: false
  end

  create_table "rn_pou", primary_key: "kod", id: :integer, default: 0, charset: "utf8mb3", force: :cascade do |t|
    t.string "nazev", limit: 48
    t.boolean "nespravny"
    t.integer "orp_kod"
    t.integer "spravni_obec_kod"
    t.bigint "id_trans_ruian"
    t.date "plati_od"
    t.bigint "nz_id_globalni"
    t.boolean "zmena_grafiky"
    t.integer "definicni_bod_x"
    t.integer "definicni_bod_y"
    t.date "datum_vzniku"
    t.index ["id_trans_ruian"], name: "id_trans_ruian"
    t.index ["nazev"], name: "nazev"
    t.index ["nz_id_globalni"], name: "nz_id_globalni"
    t.index ["orp_kod"], name: "orp_kod"
    t.index ["plati_od"], name: "plati_od"
    t.index ["spravni_obec_kod"], name: "spravni_obec_kod"
  end

  create_table "rn_region_soudrznosti", primary_key: "kod", id: :integer, default: 0, charset: "utf8mb3", force: :cascade do |t|
    t.string "nazev", limit: 32
    t.boolean "nespravny"
    t.integer "stat_kod"
    t.bigint "id_trans_ruian"
    t.string "nuts_lau", limit: 6
    t.date "plati_od"
    t.bigint "nz_id_globalni"
    t.boolean "zmena_grafiky"
    t.integer "definicni_bod_x"
    t.integer "definicni_bod_y"
    t.date "datum_vzniku"
    t.index ["id_trans_ruian"], name: "id_trans_ruian"
    t.index ["nazev"], name: "nazev"
    t.index ["nuts_lau"], name: "nuts_lau"
    t.index ["nz_id_globalni"], name: "nz_id_globalni"
    t.index ["plati_od"], name: "plati_od"
    t.index ["stat_kod"], name: "stat_kod"
  end

  create_table "rn_spravni_obvod", primary_key: "kod", id: :integer, default: 0, charset: "utf8mb3", force: :cascade do |t|
    t.string "nazev", limit: 32
    t.boolean "nespravny"
    t.integer "obec_kod"
    t.integer "spravni_momc_kod"
    t.bigint "id_trans_ruian"
    t.date "plati_od"
    t.bigint "nz_id_globalni"
    t.boolean "zmena_grafiky"
    t.integer "definicni_bod_x"
    t.integer "definicni_bod_y"
    t.date "datum_vzniku"
    t.index ["id_trans_ruian"], name: "id_trans_ruian"
    t.index ["nazev"], name: "nazev"
    t.index ["nz_id_globalni"], name: "nz_id_globalni"
    t.index ["obec_kod"], name: "obec_kod"
    t.index ["plati_od"], name: "plati_od"
    t.index ["spravni_momc_kod"], name: "spravni_momc_kod"
  end

  create_table "rn_stat", primary_key: "kod", id: :integer, default: 0, charset: "utf8mb3", force: :cascade do |t|
    t.string "nazev", limit: 32
    t.boolean "nespravny"
    t.bigint "id_trans_ruian"
    t.string "nuts_lau", limit: 6
    t.date "plati_od"
    t.bigint "nz_id_globalni"
    t.boolean "zmena_grafiky"
    t.integer "definicni_bod_x"
    t.integer "definicni_bod_y"
    t.date "datum_vzniku"
    t.index ["id_trans_ruian"], name: "id_trans_ruian"
    t.index ["nazev"], name: "nazev"
    t.index ["nuts_lau"], name: "nuts_lau"
    t.index ["nz_id_globalni"], name: "nz_id_globalni"
    t.index ["plati_od"], name: "plati_od"
  end

  create_table "rn_stavebni_objekt", primary_key: "kod", id: :integer, default: 0, charset: "utf8mb3", force: :cascade do |t|
    t.boolean "nespravny"
    t.bigint "identifikacni_parcela_id"
    t.integer "momc_kod"
    t.integer "cobce_kod"
    t.bigint "budova_id"
    t.date "dokonceni"
    t.integer "je_vytah_kod"
    t.boolean "zmena_grafiky"
    t.integer "druh_konstrukce_kod"
    t.boolean "zmena_detailu"
    t.integer "obestaveny_prostor"
    t.integer "pocet_bytu"
    t.integer "pocet_podlazi"
    t.integer "podlahova_plocha"
    t.boolean "pripoj_el_energie"
    t.integer "pripoj_kanal_sit_kod"
    t.integer "pripoj_plyn_kod"
    t.integer "pripoj_vodovod_kod"
    t.integer "typ_kod"
    t.integer "zastavena_plocha"
    t.integer "zpusob_vytapeni_kod"
    t.integer "zpusob_vyuziti_kod"
    t.bigint "id_trans_ruian"
    t.date "plati_od"
    t.bigint "nz_id_globalni"
    t.integer "definicni_bod_x"
    t.integer "definicni_bod_y"
    t.index ["cobce_kod"], name: "cobce_kod"
    t.index ["druh_konstrukce_kod"], name: "druh_konstrukce_kod"
    t.index ["id_trans_ruian"], name: "id_trans_ruian"
    t.index ["identifikacni_parcela_id"], name: "identifikacni_parcela_id"
    t.index ["je_vytah_kod"], name: "je_vytah_kod"
    t.index ["momc_kod"], name: "momc_kod"
    t.index ["nz_id_globalni"], name: "nz_id_globalni"
    t.index ["plati_od"], name: "plati_od"
    t.index ["pripoj_kanal_sit_kod"], name: "pripoj_kanal_sit_kod"
    t.index ["pripoj_plyn_kod"], name: "pripoj_plyn_kod"
    t.index ["pripoj_vodovod_kod"], name: "pripoj_vodovod_kod"
    t.index ["typ_kod"], name: "typ_kod"
    t.index ["zpusob_vytapeni_kod"], name: "zpusob_vytapeni_kod"
    t.index ["zpusob_vyuziti_kod"], name: "zpusob_vyuziti_kod"
  end

  create_table "rn_stavebni_objekt_cd", primary_key: ["kod", "cislo_domovni"], charset: "utf8mb3", force: :cascade do |t|
    t.integer "kod", default: 0, null: false
    t.integer "cislo_domovni", default: 0, null: false
    t.integer "cobce_kod"
    t.index ["cislo_domovni"], name: "cislo_domovni"
    t.index ["cobce_kod"], name: "cobce_kod"
    t.index ["kod"], name: "kod"
  end

  create_table "rn_transakce", id: :integer, charset: "utf8mb3", force: :cascade do |t|
    t.datetime "zapsano", precision: nil, null: false
    t.index ["zapsano"], name: "zapsano"
  end

  create_table "rn_ulice", primary_key: "kod", id: :integer, default: 0, charset: "utf8mb3", force: :cascade do |t|
    t.string "nazev", limit: 48
    t.boolean "nespravny"
    t.integer "obec_kod"
    t.bigint "id_trans_ruian"
    t.date "plati_od"
    t.bigint "nz_id_globalni"
    t.boolean "zmena_grafiky"
    t.index ["id_trans_ruian"], name: "id_trans_ruian"
    t.index ["nazev"], name: "nazev"
    t.index ["nz_id_globalni"], name: "nz_id_globalni"
    t.index ["obec_kod"], name: "obec_kod"
    t.index ["plati_od"], name: "plati_od"
  end

  create_table "rn_vusc", primary_key: "kod", id: :integer, default: 0, charset: "utf8mb3", force: :cascade do |t|
    t.string "nazev", limit: 32
    t.boolean "nespravny"
    t.integer "regsoudr_kod"
    t.bigint "id_trans_ruian"
    t.string "nuts_lau", limit: 6
    t.date "plati_od"
    t.bigint "nz_id_globalni"
    t.boolean "zmena_grafiky"
    t.integer "definicni_bod_x"
    t.integer "definicni_bod_y"
    t.date "datum_vzniku"
    t.index ["id_trans_ruian"], name: "id_trans_ruian"
    t.index ["nazev"], name: "nazev"
    t.index ["nuts_lau"], name: "nuts_lau"
    t.index ["nz_id_globalni"], name: "nz_id_globalni"
    t.index ["plati_od"], name: "plati_od"
    t.index ["regsoudr_kod"], name: "regsoudr_kod"
  end

  create_table "rn_zpusob_ochrany_objektu", primary_key: ["stavobj_kod", "zpusob_ochrany_kod"], charset: "utf8mb3", force: :cascade do |t|
    t.integer "stavobj_kod", default: 0, null: false
    t.integer "zpusob_ochrany_kod", default: 0, null: false
    t.bigint "id_trans_ruian"
    t.bigint "rizeni_id"
    t.index ["id_trans_ruian"], name: "id_trans_ruian"
    t.index ["rizeni_id"], name: "rizeni_id"
    t.index ["stavobj_kod"], name: "stavobj_kod"
    t.index ["zpusob_ochrany_kod"], name: "zpusob_ochrany_kod"
  end

  create_table "rn_zpusob_ochrany_pozemku", primary_key: ["parcela_id", "zpusob_ochrany_kod"], charset: "utf8mb3", force: :cascade do |t|
    t.integer "zpusob_ochrany_kod", default: 0, null: false
    t.bigint "parcela_id", default: 0, null: false
    t.bigint "id_trans_ruian"
    t.bigint "rizeni_id"
    t.index ["id_trans_ruian"], name: "id_trans_ruian"
    t.index ["parcela_id"], name: "parcela_id"
    t.index ["rizeni_id"], name: "rizeni_id"
    t.index ["zpusob_ochrany_kod"], name: "zpusob_ochrany_kod"
  end

  create_table "rn_zsj", primary_key: "kod", id: :integer, default: 0, charset: "utf8mb3", force: :cascade do |t|
    t.string "nazev", limit: 48
    t.boolean "nespravny"
    t.integer "katuz_kod"
    t.integer "charakter_zsj_kod"
    t.string "mluv_char_pad_2", limit: 48
    t.string "mluv_char_pad_3", limit: 48
    t.string "mluv_char_pad_4", limit: 48
    t.string "mluv_char_pad_5", limit: 48
    t.string "mluv_char_pad_6", limit: 48
    t.string "mluv_char_pad_7", limit: 48
    t.bigint "vymera"
    t.date "plati_od"
    t.boolean "zmena_grafiky"
    t.bigint "nz_id_globalni"
    t.bigint "id_trans_ruian"
    t.integer "definicni_bod_x"
    t.integer "definicni_bod_y"
    t.date "datum_vzniku"
    t.index ["charakter_zsj_kod"], name: "charakter_zsj_kod"
    t.index ["id_trans_ruian"], name: "id_trans_ruian"
    t.index ["katuz_kod"], name: "katuz_kod"
    t.index ["nazev"], name: "nazev"
    t.index ["nz_id_globalni"], name: "nz_id_globalni"
    t.index ["plati_od"], name: "plati_od"
  end

  create_table "sessions", id: :integer, charset: "utf8mb3", force: :cascade do |t|
    t.string "session_id", null: false
    t.text "data"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.index ["created_at"], name: "index_sessions_on_created_at"
    t.index ["session_id"], name: "index_sessions_on_session_id"
    t.index ["updated_at"], name: "index_sessions_on_updated_at"
  end

  create_table "zrusene_prvky", id: :integer, charset: "utf8mb3", force: :cascade do |t|
    t.string "typ_prvku"
    t.bigint "id_prvku"
    t.date "datum_zruseni"
    t.index ["id_prvku"], name: "id_prvku"
    t.index ["typ_prvku"], name: "typ_prvku"
  end

  create_table "zrusene_prvky_old", id: :integer, charset: "utf8mb3", force: :cascade do |t|
    t.string "typ_prvku"
    t.bigint "id_prvku"
    t.date "datum_zruseni"
    t.index ["id_prvku"], name: "id_prvku"
    t.index ["typ_prvku"], name: "typ_prvku"
  end
end
