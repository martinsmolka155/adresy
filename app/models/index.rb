class Index < ActiveRecord::Migration[8.0]
  # aby aktualizace byla rychla smazou se pred ni vsechny indexy a pak se znovu po aktualizaci vytvori
  def self.up
    suppress_messages do
      add_index 'rn_adresni_misto', ['adrp_psc'], :name => 'adrp_psc', :if_not_exists => true
      add_index 'rn_adresni_misto', ['stavobj_kod'], :name => 'stavobj_kod', :if_not_exists => true
      add_index 'rn_adresni_misto', ['ulice_kod'], :name => 'ulice_kod', :if_not_exists => true
      add_index 'rn_adresni_misto', ['nz_id_globalni'], :name => 'nz_id_globalni', :if_not_exists => true
      add_index 'rn_adresni_misto', ['id_trans_ruian'], :name => 'id_trans_ruian', :if_not_exists => true
      add_index 'rn_adresni_misto', ['cislo_domovni'], :name => 'cislo_domovni', :if_not_exists => true
      add_index 'rn_adresni_misto', ['cislo_orientacni_hodnota'], :name => 'cislo_orientacni_hodnota', :if_not_exists => true
      add_index 'rn_adresni_misto', ['cislo_orientacni_pismeno'], :name => 'cislo_orientacni_pismeno', :if_not_exists => true
      add_index 'rn_adresni_misto', ['plati_od'], :name => 'plati_od', :if_not_exists => true
      add_index 'rn_adresni_misto', ['vo_kod'], :name => 'vo_kod', :if_not_exists => true

      add_index 'rn_bonit_dily_parcel', ['id_trans_ruian'], :name => 'id_trans_ruian', :if_not_exists => true
      add_index 'rn_bonit_dily_parcel', ['bpej_kod'], :name => 'bpej_kod', :if_not_exists => true

      add_index 'rn_cast_obce', ['obec_kod'], :name => 'obec_kod', :if_not_exists => true
      add_index 'rn_cast_obce', ['nz_id_globalni'], :name => 'nz_id_globalni', :if_not_exists => true
      add_index 'rn_cast_obce', ['id_trans_ruian'], :name => 'id_trans_ruian', :if_not_exists => true
      add_index 'rn_cast_obce', ['nazev'], :name => 'nazev', :if_not_exists => true
      add_index 'rn_cast_obce', ['plati_od'], :name => 'plati_od', :if_not_exists => true

      add_index 'rn_detailni_tea', ['druh_konstrukce_kod'], :name => 'druh_konstrukce_kod', :if_not_exists => true
      add_index 'rn_detailni_tea', ['pripoj_kanal_sit_kod'], :name => 'pripoj_kanal_sit_kod', :if_not_exists => true
      add_index 'rn_detailni_tea', ['pripoj_plyn_kod'], :name => 'pripoj_plyn_kod', :if_not_exists => true
      add_index 'rn_detailni_tea', ['pripoj_vodovod_kod'], :name => 'pripoj_vodovod_kod', :if_not_exists => true
      add_index 'rn_detailni_tea', ['stavobj_kod'], :name => 'stavobj_kod', :if_not_exists => true
      add_index 'rn_detailni_tea', ['zpusob_vytapeni_kod'], :name => 'zpusob_vytapeni_kod', :if_not_exists => true
      add_index 'rn_detailni_tea', ['nz_id_globalni'], :name => 'nz_id_globalni', :if_not_exists => true
      add_index 'rn_detailni_tea', ['id_trans_ruian'], :name => 'id_trans_ruian', :if_not_exists => true
      add_index 'rn_detailni_tea', ['plati_od'], :name => 'plati_od', :if_not_exists => true

      add_index 'rn_detailni_tea_ad', ['dettean_kod'], :name => 'dettean_kod', :if_not_exists => true
      add_index 'rn_detailni_tea_ad', ['adr_misto_kod'], :name => 'adr_misto_kod', :if_not_exists => true

      add_index 'rn_katastralni_uzemi', ['obec_kod'], :name => 'obec_kod', :if_not_exists => true
      add_index 'rn_katastralni_uzemi', ['nz_id_globalni'], :name => 'nz_id_globalni', :if_not_exists => true
      add_index 'rn_katastralni_uzemi', ['id_trans_ruian'], :name => 'id_trans_ruian', :if_not_exists => true
      add_index 'rn_katastralni_uzemi', ['plati_od'], :name => 'plati_od', :if_not_exists => true
      add_index 'rn_katastralni_uzemi', ['nazev'], :name => 'nazev', :if_not_exists => true

      add_index 'rn_kraj', ['stat_kod'], :name => 'stat_kod', :if_not_exists => true
      add_index 'rn_kraj', ['nz_id_globalni'], :name => 'nz_id_globalni', :if_not_exists => true
      add_index 'rn_kraj', ['id_trans_ruian'], :name => 'id_trans_ruian', :if_not_exists => true
      add_index 'rn_kraj', ['nazev'], :name => 'nazev', :if_not_exists => true
      add_index 'rn_kraj', ['plati_od'], :name => 'plati_od', :if_not_exists => true

      add_index 'rn_momc', ['mop_kod'], :name => 'mop_kod', :if_not_exists => true
      add_index 'rn_momc', ['obec_kod'], :name => 'obec_kod', :if_not_exists => true
      add_index 'rn_momc', ['spravobv_kod'], :name => 'spravobv_kod', :if_not_exists => true
      add_index 'rn_momc', ['nz_id_globalni'], :name => 'nz_id_globalni', :if_not_exists => true
      add_index 'rn_momc', ['id_trans_ruian'], :name => 'id_trans_ruian', :if_not_exists => true
      add_index 'rn_momc', ['nazev'], :name => 'nazev', :if_not_exists => true
      add_index 'rn_momc', ['plati_od'], :name => 'plati_od', :if_not_exists => true

      add_index 'rn_mop', ['obec_kod'], :name => 'obec_kod', :if_not_exists => true
      add_index 'rn_mop', ['nz_id_globalni'], :name => 'nz_id_globalni', :if_not_exists => true
      add_index 'rn_mop', ['id_trans_ruian'], :name => 'id_trans_ruian', :if_not_exists => true
      add_index 'rn_mop', ['plati_od'], :name => 'plati_od', :if_not_exists => true
      add_index 'rn_mop', ['nazev'], :name => 'nazev', :if_not_exists => true

      add_index 'rn_obec', ['cleneni_sm_rozsah_kod'], :name => 'cleneni_sm_rozsah_kod', :if_not_exists => true
      add_index 'rn_obec', ['cleneni_sm_typ_kod'], :name => 'cleneni_sm_typ_kod', :if_not_exists => true
      add_index 'rn_obec', ['okres_kod'], :name => 'okres_kod', :if_not_exists => true
      add_index 'rn_obec', ['pou_kod'], :name => 'pou_kod', :if_not_exists => true
      add_index 'rn_obec', ['status_kod'], :name => 'status_kod', :if_not_exists => true
      add_index 'rn_obec', ['nz_id_globalni'], :name => 'nz_id_globalni', :if_not_exists => true
      add_index 'rn_obec', ['id_trans_ruian'], :name => 'id_trans_ruian', :if_not_exists => true
      add_index 'rn_obec', ['plati_od'], :name => 'plati_od', :if_not_exists => true
      add_index 'rn_obec', ['nazev'], :name => 'nazev', :if_not_exists => true

      add_index 'rn_okres', ['kraj_kod'], :name => 'kraj_kod', :if_not_exists => true
      add_index 'rn_okres', ['vusc_kod'], :name => 'vusc_kod', :if_not_exists => true
      add_index 'rn_okres', ['nz_id_globalni'], :name => 'nz_id_globalni', :if_not_exists => true
      add_index 'rn_okres', ['id_trans_ruian'], :name => 'id_trans_ruian', :if_not_exists => true
      add_index 'rn_okres', ['plati_od'], :name => 'plati_od', :if_not_exists => true
      add_index 'rn_okres', ['nazev'], :name => 'nazev', :if_not_exists => true

      add_index 'rn_orp', ['spravni_obec_kod'], :name => 'spravni_obec_kod', :if_not_exists => true
      add_index 'rn_orp', ['vusc_kod'], :name => 'vusc_kod', :if_not_exists => true
      add_index 'rn_orp', ['nz_id_globalni'], :name => 'nz_id_globalni', :if_not_exists => true
      add_index 'rn_orp', ['id_trans_ruian'], :name => 'id_trans_ruian', :if_not_exists => true
      add_index 'rn_orp', ['plati_od'], :name => 'plati_od', :if_not_exists => true
      add_index 'rn_orp', ['nazev'], :name => 'nazev', :if_not_exists => true

      add_index 'rn_parcela', ['druh_cislovani_kod'], :name => 'druh_cislovani_kod', :if_not_exists => true
      add_index 'rn_parcela', ['druh_pozemku_kod'], :name => 'druh_pozemku_kod', :if_not_exists => true
      add_index 'rn_parcela', ['katuz_kod'], :name => 'katuz_kod', :if_not_exists => true
      add_index 'rn_parcela', ['zpusob_vyu_poz_kod'], :name => 'zpusob_vyu_poz_kod', :if_not_exists => true
      add_index 'rn_parcela', ['id_trans_ruian'], :name => 'id_trans_ruian', :if_not_exists => true
      add_index 'rn_parcela', ['plati_od'], :name => 'plati_od', :if_not_exists => true

      add_index 'rn_pou', ['orp_kod'], :name => 'orp_kod', :if_not_exists => true
      add_index 'rn_pou', ['spravni_obec_kod'], :name => 'spravni_obec_kod', :if_not_exists => true
      add_index 'rn_pou', ['nz_id_globalni'], :name => 'nz_id_globalni', :if_not_exists => true
      add_index 'rn_pou', ['id_trans_ruian'], :name => 'id_trans_ruian', :if_not_exists => true
      add_index 'rn_pou', ['plati_od'], :name => 'plati_od', :if_not_exists => true
      add_index 'rn_pou', ['nazev'], :name => 'nazev', :if_not_exists => true

      add_index 'rn_region_soudrznosti', ['stat_kod'], :name => 'stat_kod', :if_not_exists => true
      add_index 'rn_region_soudrznosti', ['nz_id_globalni'], :name => 'nz_id_globalni', :if_not_exists => true
      add_index 'rn_region_soudrznosti', ['id_trans_ruian'], :name => 'id_trans_ruian', :if_not_exists => true
      add_index 'rn_region_soudrznosti', ['nuts_lau'], :name => 'nuts_lau', :if_not_exists => true
      add_index 'rn_region_soudrznosti', ['plati_od'], :name => 'plati_od', :if_not_exists => true
      add_index 'rn_region_soudrznosti', ['nazev'], :name => 'nazev', :if_not_exists => true

      add_index 'rn_spravni_obvod', ['obec_kod'], :name => 'obec_kod', :if_not_exists => true
      add_index 'rn_spravni_obvod', ['spravni_momc_kod'], :name => 'spravni_momc_kod', :if_not_exists => true
      add_index 'rn_spravni_obvod', ['nz_id_globalni'], :name => 'nz_id_globalni', :if_not_exists => true
      add_index 'rn_spravni_obvod', ['id_trans_ruian'], :name => 'id_trans_ruian', :if_not_exists => true
      add_index 'rn_spravni_obvod', ['plati_od'], :name => 'plati_od', :if_not_exists => true
      add_index 'rn_spravni_obvod', ['nazev'], :name => 'nazev', :if_not_exists => true

      add_index 'rn_stat', ['nz_id_globalni'], :name => 'nz_id_globalni', :if_not_exists => true
      add_index 'rn_stat', ['id_trans_ruian'], :name => 'id_trans_ruian', :if_not_exists => true
      add_index 'rn_stat', ['nuts_lau'], :name => 'nuts_lau', :if_not_exists => true
      add_index 'rn_stat', ['plati_od'], :name => 'plati_od', :if_not_exists => true
      add_index 'rn_stat', ['nazev'], :name => 'nazev', :if_not_exists => true

      add_index 'rn_stavebni_objekt', ['cobce_kod'], :name => 'cobce_kod', :if_not_exists => true
      add_index 'rn_stavebni_objekt', ['druh_konstrukce_kod'], :name => 'druh_konstrukce_kod', :if_not_exists => true
      add_index 'rn_stavebni_objekt', ['je_vytah_kod'], :name => 'je_vytah_kod', :if_not_exists => true
      add_index 'rn_stavebni_objekt', ['momc_kod'], :name => 'momc_kod', :if_not_exists => true
      add_index 'rn_stavebni_objekt', ['pripoj_kanal_sit_kod'], :name => 'pripoj_kanal_sit_kod', :if_not_exists => true
      add_index 'rn_stavebni_objekt', ['pripoj_plyn_kod'], :name => 'pripoj_plyn_kod', :if_not_exists => true
      add_index 'rn_stavebni_objekt', ['pripoj_vodovod_kod'], :name => 'pripoj_vodovod_kod', :if_not_exists => true
      add_index 'rn_stavebni_objekt', ['typ_kod'], :name => 'typ_kod', :if_not_exists => true
      add_index 'rn_stavebni_objekt', ['zpusob_vytapeni_kod'], :name => 'zpusob_vytapeni_kod', :if_not_exists => true
      add_index 'rn_stavebni_objekt', ['zpusob_vyuziti_kod'], :name => 'zpusob_vyuziti_kod', :if_not_exists => true
      add_index 'rn_stavebni_objekt', ['nz_id_globalni'], :name => 'nz_id_globalni', :if_not_exists => true
      add_index 'rn_stavebni_objekt', ['id_trans_ruian'], :name => 'id_trans_ruian', :if_not_exists => true
      add_index 'rn_stavebni_objekt', ['plati_od'], :name => 'plati_od', :if_not_exists => true
      add_index 'rn_stavebni_objekt', ['identifikacni_parcela_id'], :name => 'identifikacni_parcela_id', :if_not_exists => true

      add_index 'rn_stavebni_objekt_cd', ['cobce_kod'], :name => 'cobce_kod', :if_not_exists => true
      add_index 'rn_stavebni_objekt_cd', ['kod'], :name => 'kod', :if_not_exists => true
      add_index 'rn_stavebni_objekt_cd', ['cislo_domovni'], :name => 'cislo_domovni', :if_not_exists => true

      add_index 'rn_ulice', ['obec_kod'], :name => 'obec_kod', :if_not_exists => true
      add_index 'rn_ulice', ['nz_id_globalni'], :name => 'nz_id_globalni', :if_not_exists => true
      add_index 'rn_ulice', ['id_trans_ruian'], :name => 'id_trans_ruian', :if_not_exists => true
      add_index 'rn_ulice', ['plati_od'], :name => 'plati_od', :if_not_exists => true
      add_index 'rn_ulice', ['nazev'], :name => 'nazev', :if_not_exists => true

      add_index 'rn_vusc', ['regsoudr_kod'], :name => 'regsoudr_kod', :if_not_exists => true
      add_index 'rn_vusc', ['nz_id_globalni'], :name => 'nz_id_globalni', :if_not_exists => true
      add_index 'rn_vusc', ['id_trans_ruian'], :name => 'id_trans_ruian', :if_not_exists => true
      add_index 'rn_vusc', ['nazev'], :name => 'nazev', :if_not_exists => true
      add_index 'rn_vusc', ['plati_od'], :name => 'plati_od', :if_not_exists => true
      add_index 'rn_vusc', ['nuts_lau'], :name => 'nuts_lau', :if_not_exists => true

      add_index 'rn_zpusob_ochrany_objektu', ['id_trans_ruian'], :name => 'id_trans_ruian', :if_not_exists => true
      add_index 'rn_zpusob_ochrany_objektu', ['stavobj_kod'], :name => 'stavobj_kod', :if_not_exists => true
      add_index 'rn_zpusob_ochrany_objektu', ['zpusob_ochrany_kod'], :name => 'zpusob_ochrany_kod', :if_not_exists => true
      add_index 'rn_zpusob_ochrany_objektu', ['rizeni_id'], :name => 'rizeni_id', :if_not_exists => true

      add_index 'rn_zpusob_ochrany_pozemku', ['parcela_id'], :name => 'parcela_id', :if_not_exists => true
      add_index 'rn_zpusob_ochrany_pozemku', ['id_trans_ruian'], :name => 'id_trans_ruian', :if_not_exists => true
      add_index 'rn_zpusob_ochrany_pozemku', ['rizeni_id'], :name => 'rizeni_id', :if_not_exists => true
      add_index 'rn_zpusob_ochrany_pozemku', ['zpusob_ochrany_kod'], :name => 'zpusob_ochrany_kod', :if_not_exists => true

      add_index 'rn_zsj', ['charakter_zsj_kod'], :name => 'charakter_zsj_kod', :if_not_exists => true
      add_index 'rn_zsj', ['katuz_kod'], :name => 'katuz_kod', :if_not_exists => true
      add_index 'rn_zsj', ['nz_id_globalni'], :name => 'nz_id_globalni', :if_not_exists => true
      add_index 'rn_zsj', ['id_trans_ruian'], :name => 'id_trans_ruian', :if_not_exists => true
      add_index 'rn_zsj', ['plati_od'], :name => 'plati_od', :if_not_exists => true
      add_index 'rn_zsj', ['nazev'], :name => 'nazev', :if_not_exists => true

      add_index 'rn_hlavicka', ['typ_souboru'], :name => 'typ_souboru', :if_not_exists => true
      add_index 'rn_hlavicka', ['predchozi_soubor'], :name => 'predchozi_soubor', :if_not_exists => true
      add_index 'rn_hlavicka', ['nynejsi_soubor'], :name => 'nynejsi_soubor', :if_not_exists => true
      add_index 'rn_hlavicka', ['datum'], :name => 'datum', :if_not_exists => true

      add_index 'rn_transakce', ['zapsano'], :name => 'zapsano', :if_not_exists => true

      add_index 'zrusene_prvky', ['id_prvku'], :name => 'id_prvku', :if_not_exists => true
      add_index 'zrusene_prvky', ['typ_prvku'], :name => 'typ_prvku', :if_not_exists => true
    end
  end

  def self.down
    suppress_messages do
      remove_index 'rn_adresni_misto', :name => 'adrp_psc', :if_exists => true
      remove_index 'rn_adresni_misto', :name => 'stavobj_kod', :if_exists => true
      remove_index 'rn_adresni_misto', :name => 'ulice_kod', :if_exists => true
      remove_index 'rn_adresni_misto', :name => 'nz_id_globalni', :if_exists => true
      remove_index 'rn_adresni_misto', :name => 'id_trans_ruian', :if_exists => true
      remove_index 'rn_adresni_misto', :name => 'cislo_domovni', :if_exists => true
      remove_index 'rn_adresni_misto', :name => 'cislo_orientacni_hodnota', :if_exists => true
      remove_index 'rn_adresni_misto', :name => 'cislo_orientacni_pismeno', :if_exists => true
      remove_index 'rn_adresni_misto', :name => 'plati_od', :if_exists => true
      remove_index 'rn_adresni_misto', :name => 'vo_kod', :if_exists => true

      remove_index 'rn_bonit_dily_parcel', :name => 'id_trans_ruian', :if_exists => true
      remove_index 'rn_bonit_dily_parcel', :name => 'bpej_kod', :if_exists => true

      remove_index 'rn_cast_obce', :name => 'obec_kod', :if_exists => true
      remove_index 'rn_cast_obce', :name => 'nz_id_globalni', :if_exists => true
      remove_index 'rn_cast_obce', :name => 'id_trans_ruian', :if_exists => true
      remove_index 'rn_cast_obce', :name => 'nazev', :if_exists => true
      remove_index 'rn_cast_obce', :name => 'plati_od', :if_exists => true

      remove_index 'rn_detailni_tea', :name => 'druh_konstrukce_kod', :if_exists => true
      remove_index 'rn_detailni_tea', :name => 'pripoj_kanal_sit_kod', :if_exists => true
      remove_index 'rn_detailni_tea', :name => 'pripoj_plyn_kod', :if_exists => true
      remove_index 'rn_detailni_tea', :name => 'pripoj_vodovod_kod', :if_exists => true
      remove_index 'rn_detailni_tea', :name => 'stavobj_kod', :if_exists => true
      remove_index 'rn_detailni_tea', :name => 'zpusob_vytapeni_kod', :if_exists => true
      remove_index 'rn_detailni_tea', :name => 'nz_id_globalni', :if_exists => true
      remove_index 'rn_detailni_tea', :name => 'id_trans_ruian', :if_exists => true
      remove_index 'rn_detailni_tea', :name => 'plati_od', :if_exists => true

      remove_index 'rn_detailni_tea_ad', :name => 'dettean_kod', :if_exists => true
      remove_index 'rn_detailni_tea_ad', :name => 'adr_misto_kod', :if_exists => true

      remove_index 'rn_katastralni_uzemi', :name => 'obec_kod', :if_exists => true
      remove_index 'rn_katastralni_uzemi', :name => 'nz_id_globalni', :if_exists => true
      remove_index 'rn_katastralni_uzemi', :name => 'id_trans_ruian', :if_exists => true
      remove_index 'rn_katastralni_uzemi', :name => 'plati_od', :if_exists => true
      remove_index 'rn_katastralni_uzemi', :name => 'nazev', :if_exists => true

      remove_index 'rn_kraj', :name => 'stat_kod', :if_exists => true
      remove_index 'rn_kraj', :name => 'nz_id_globalni', :if_exists => true
      remove_index 'rn_kraj', :name => 'id_trans_ruian', :if_exists => true
      remove_index 'rn_kraj', :name => 'nazev', :if_exists => true
      remove_index 'rn_kraj', :name => 'plati_od', :if_exists => true

      remove_index 'rn_momc', :name => 'mop_kod', :if_exists => true
      remove_index 'rn_momc', :name => 'obec_kod', :if_exists => true
      remove_index 'rn_momc', :name => 'spravobv_kod', :if_exists => true
      remove_index 'rn_momc', :name => 'nz_id_globalni', :if_exists => true
      remove_index 'rn_momc', :name => 'id_trans_ruian', :if_exists => true
      remove_index 'rn_momc', :name => 'nazev', :if_exists => true
      remove_index 'rn_momc', :name => 'plati_od', :if_exists => true

      remove_index 'rn_mop', :name => 'obec_kod', :if_exists => true
      remove_index 'rn_mop', :name => 'nz_id_globalni', :if_exists => true
      remove_index 'rn_mop', :name => 'id_trans_ruian', :if_exists => true
      remove_index 'rn_mop', :name => 'plati_od', :if_exists => true
      remove_index 'rn_mop', :name => 'nazev', :if_exists => true

      remove_index 'rn_obec', :name => 'cleneni_sm_rozsah_kod', :if_exists => true
      remove_index 'rn_obec', :name => 'cleneni_sm_typ_kod', :if_exists => true
      remove_index 'rn_obec', :name => 'okres_kod', :if_exists => true
      remove_index 'rn_obec', :name => 'pou_kod', :if_exists => true
      remove_index 'rn_obec', :name => 'status_kod', :if_exists => true
      remove_index 'rn_obec', :name => 'nz_id_globalni', :if_exists => true
      remove_index 'rn_obec', :name => 'id_trans_ruian', :if_exists => true
      remove_index 'rn_obec', :name => 'plati_od', :if_exists => true
      remove_index 'rn_obec', :name => 'nazev', :if_exists => true

      remove_index 'rn_okres', :name => 'kraj_kod', :if_exists => true
      remove_index 'rn_okres', :name => 'vusc_kod', :if_exists => true
      remove_index 'rn_okres', :name => 'nz_id_globalni', :if_exists => true
      remove_index 'rn_okres', :name => 'id_trans_ruian', :if_exists => true
      remove_index 'rn_okres', :name => 'plati_od', :if_exists => true
      remove_index 'rn_okres', :name => 'nazev', :if_exists => true

      remove_index 'rn_orp', :name => 'spravni_obec_kod', :if_exists => true
      remove_index 'rn_orp', :name => 'vusc_kod', :if_exists => true
      remove_index 'rn_orp', :name => 'nz_id_globalni', :if_exists => true
      remove_index 'rn_orp', :name => 'id_trans_ruian', :if_exists => true
      remove_index 'rn_orp', :name => 'plati_od', :if_exists => true
      remove_index 'rn_orp', :name => 'nazev', :if_exists => true

      remove_index 'rn_parcela', :name => 'druh_cislovani_kod', :if_exists => true
      remove_index 'rn_parcela', :name => 'druh_pozemku_kod', :if_exists => true
      remove_index 'rn_parcela', :name => 'katuz_kod', :if_exists => true
      remove_index 'rn_parcela', :name => 'zpusob_vyu_poz_kod', :if_exists => true
      remove_index 'rn_parcela', :name => 'id_trans_ruian', :if_exists => true
      remove_index 'rn_parcela', :name => 'plati_od', :if_exists => true

      remove_index 'rn_pou', :name => 'orp_kod', :if_exists => true
      remove_index 'rn_pou', :name => 'spravni_obec_kod', :if_exists => true
      remove_index 'rn_pou', :name => 'nz_id_globalni', :if_exists => true
      remove_index 'rn_pou', :name => 'id_trans_ruian', :if_exists => true
      remove_index 'rn_pou', :name => 'plati_od', :if_exists => true
      remove_index 'rn_pou', :name => 'nazev', :if_exists => true

      remove_index 'rn_region_soudrznosti', :name => 'stat_kod', :if_exists => true
      remove_index 'rn_region_soudrznosti', :name => 'nz_id_globalni', :if_exists => true
      remove_index 'rn_region_soudrznosti', :name => 'id_trans_ruian', :if_exists => true
      remove_index 'rn_region_soudrznosti', :name => 'nuts_lau', :if_exists => true
      remove_index 'rn_region_soudrznosti', :name => 'plati_od', :if_exists => true
      remove_index 'rn_region_soudrznosti', :name => 'nazev', :if_exists => true

      remove_index 'rn_spravni_obvod', :name => 'obec_kod', :if_exists => true
      remove_index 'rn_spravni_obvod', :name => 'spravni_momc_kod', :if_exists => true
      remove_index 'rn_spravni_obvod', :name => 'nz_id_globalni', :if_exists => true
      remove_index 'rn_spravni_obvod', :name => 'id_trans_ruian', :if_exists => true
      remove_index 'rn_spravni_obvod', :name => 'plati_od', :if_exists => true
      remove_index 'rn_spravni_obvod', :name => 'nazev', :if_exists => true

      remove_index 'rn_stat', :name => 'nz_id_globalni', :if_exists => true
      remove_index 'rn_stat', :name => 'id_trans_ruian', :if_exists => true
      remove_index 'rn_stat', :name => 'nuts_lau', :if_exists => true
      remove_index 'rn_stat', :name => 'plati_od', :if_exists => true
      remove_index 'rn_stat', :name => 'nazev', :if_exists => true

      remove_index 'rn_stavebni_objekt', :name => 'cobce_kod', :if_exists => true
      remove_index 'rn_stavebni_objekt', :name => 'druh_konstrukce_kod', :if_exists => true
      remove_index 'rn_stavebni_objekt', :name => 'je_vytah_kod', :if_exists => true
      remove_index 'rn_stavebni_objekt', :name => 'momc_kod', :if_exists => true
      remove_index 'rn_stavebni_objekt', :name => 'pripoj_kanal_sit_kod', :if_exists => true
      remove_index 'rn_stavebni_objekt', :name => 'pripoj_plyn_kod', :if_exists => true
      remove_index 'rn_stavebni_objekt', :name => 'pripoj_vodovod_kod', :if_exists => true
      remove_index 'rn_stavebni_objekt', :name => 'typ_kod', :if_exists => true
      remove_index 'rn_stavebni_objekt', :name => 'zpusob_vytapeni_kod', :if_exists => true
      remove_index 'rn_stavebni_objekt', :name => 'zpusob_vyuziti_kod', :if_exists => true
      remove_index 'rn_stavebni_objekt', :name => 'nz_id_globalni', :if_exists => true
      remove_index 'rn_stavebni_objekt', :name => 'id_trans_ruian', :if_exists => true
      remove_index 'rn_stavebni_objekt', :name => 'plati_od', :if_exists => true
      remove_index 'rn_stavebni_objekt', :name => 'identifikacni_parcela_id', :if_exists => true

      remove_index 'rn_stavebni_objekt_cd', :name => 'cobce_kod', :if_exists => true
      remove_index 'rn_stavebni_objekt_cd', :name => 'kod', :if_exists => true
      remove_index 'rn_stavebni_objekt_cd', :name => 'cislo_domovni', :if_exists => true

      remove_index 'rn_ulice', :name => 'obec_kod', :if_exists => true
      remove_index 'rn_ulice', :name => 'nz_id_globalni', :if_exists => true
      remove_index 'rn_ulice', :name => 'id_trans_ruian', :if_exists => true
      remove_index 'rn_ulice', :name => 'plati_od', :if_exists => true
      remove_index 'rn_ulice', :name => 'nazev', :if_exists => true

      remove_index 'rn_vusc', :name => 'regsoudr_kod', :if_exists => true
      remove_index 'rn_vusc', :name => 'nz_id_globalni', :if_exists => true
      remove_index 'rn_vusc', :name => 'id_trans_ruian', :if_exists => true
      remove_index 'rn_vusc', :name => 'nazev', :if_exists => true
      remove_index 'rn_vusc', :name => 'plati_od', :if_exists => true
      remove_index 'rn_vusc', :name => 'nuts_lau', :if_exists => true

      remove_index 'rn_zpusob_ochrany_objektu', :name => 'id_trans_ruian', :if_exists => true
      remove_index 'rn_zpusob_ochrany_objektu', :name => 'stavobj_kod', :if_exists => true
      remove_index 'rn_zpusob_ochrany_objektu', :name => 'zpusob_ochrany_kod', :if_exists => true
      remove_index 'rn_zpusob_ochrany_objektu', :name => 'rizeni_id', :if_exists => true

      remove_index 'rn_zpusob_ochrany_pozemku', :name => 'parcela_id', :if_exists => true
      remove_index 'rn_zpusob_ochrany_pozemku', :name => 'id_trans_ruian', :if_exists => true
      remove_index 'rn_zpusob_ochrany_pozemku', :name => 'rizeni_id', :if_exists => true
      remove_index 'rn_zpusob_ochrany_pozemku', :name => 'zpusob_ochrany_kod', :if_exists => true

      remove_index 'rn_zsj', :name => 'charakter_zsj_kod', :if_exists => true
      remove_index 'rn_zsj', :name => 'katuz_kod', :if_exists => true
      remove_index 'rn_zsj', :name => 'nz_id_globalni', :if_exists => true
      remove_index 'rn_zsj', :name => 'id_trans_ruian', :if_exists => true
      remove_index 'rn_zsj', :name => 'plati_od', :if_exists => true
      remove_index 'rn_zsj', :name => 'nazev', :if_exists => true

      remove_index 'rn_hlavicka', :name => 'typ_souboru', :if_exists => true
      remove_index 'rn_hlavicka', :name => 'predchozi_soubor', :if_exists => true
      remove_index 'rn_hlavicka', :name => 'nynejsi_soubor', :if_exists => true
      remove_index 'rn_hlavicka', :name => 'datum', :if_exists => true

      remove_index 'rn_transakce', :name => 'zapsano', :if_exists => true

      remove_index 'zrusene_prvky', :name => 'id_prvku', :if_exists => true
      remove_index 'zrusene_prvky', :name => 'typ_prvku', :if_exists => true
    end
  end
end
