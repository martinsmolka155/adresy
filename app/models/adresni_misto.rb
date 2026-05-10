# == Schema Information
#
# Table name: rn_adresni_misto
#
#  kod                      :integer          default(0), not null, primary key
#  nespravny                :boolean
#  adrp_psc                 :integer
#  ulice_kod                :integer
#  stavobj_kod              :integer
#  cislo_domovni            :integer
#  cislo_orientacni_hodnota :integer
#  cislo_orientacni_pismeno :string(1)
#  id_trans_ruian           :integer
#  plati_od                 :date
#  zmena_grafiky            :boolean
#  nz_id_globalni           :integer
#  definicni_bod_x          :integer
#  definicni_bod_y          :integer
#  vo_kod                   :integer
#

class AdresniMisto < Ruian
  belongs_to :ulice, class_name: Ulice.name, primary_key: 'kod', foreign_key: 'ulice_kod'
  belongs_to :stavebni_objekt, class_name: StavebniObjekt.name, primary_key: 'kod', foreign_key: 'stavobj_kod'
  has_one :cast_obce, through: :stavebni_objekt
  has_one :obec, through: :cast_obce
  has_one :okres, through: :obec
  has_one :kraj, through: :okres
  has_one :vusc, through: :okres

  #default_scope {where(["`#{self.table_name}`.`plati_od` < ? ", Date.today])}

end
