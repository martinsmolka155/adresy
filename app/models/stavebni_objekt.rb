# == Schema Information
#
# Table name: rn_stavebni_objekt
#
#  kod                      :integer          default(0), not null, primary key
#  nespravny                :boolean
#  identifikacni_parcela_id :integer
#  momc_kod                 :integer
#  cobce_kod                :integer
#  budova_id                :integer
#  dokonceni                :date
#  je_vytah_kod             :integer
#  zmena_grafiky            :boolean
#  druh_konstrukce_kod      :integer
#  zmena_detailu            :boolean
#  obestaveny_prostor       :integer
#  pocet_bytu               :integer
#  pocet_podlazi            :integer
#  podlahova_plocha         :integer
#  pripoj_el_energie        :boolean
#  pripoj_kanal_sit_kod     :integer
#  pripoj_plyn_kod          :integer
#  pripoj_vodovod_kod       :integer
#  typ_kod                  :integer
#  zastavena_plocha         :integer
#  zpusob_vytapeni_kod      :integer
#  zpusob_vyuziti_kod       :integer
#  id_trans_ruian           :integer
#  plati_od                 :date
#  nz_id_globalni           :integer
#  definicni_bod_x          :integer
#  definicni_bod_y          :integer
#

class StavebniObjekt < Ruian
  has_one :adresni_misto, class_name: AdresniMisto.name, primary_key: 'kod', foreign_key: 'stavobj_kod'
  belongs_to :cast_obce, class_name: CastObce.name, primary_key: 'kod', foreign_key: 'cobce_kod'
  belongs_to :momc, foreign_key: :momc_kod
  has_one :obec, through: :cast_obce
  has_one :parcela, class_name: Parcela.name, primary_key: 'id', foreign_key: 'identifikacni_parcela_id'

  #default_scope {where(['`#{self.table_name}`.`plati_od` < ? ', Date.today])}

end
