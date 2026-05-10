# == Schema Information
#
# Table name: rn_ulice
#
#  kod            :integer          default(0), not null, primary key
#  nazev          :string(48)
#  nespravny      :boolean
#  obec_kod       :integer
#  id_trans_ruian :integer
#  plati_od       :date
#  nz_id_globalni :integer
#  zmena_grafiky  :boolean
#

class Ulice < Ruian
  has_many :adresni_mista, class_name: AdresniMisto.name, primary_key: "kod", foreign_key: "ulice_kod"
  belongs_to :obec, class_name: Obec.name, primary_key: "kod", foreign_key: "obec_kod"
  has_many :stavebni_objekty, through: :adresni_mista
  has_many :cast_obce, through: :stavebni_objekty#, group: :cobce_kod
  has_many :casti_obce, through: :obec

  #default_scope {where(["`#{self.table_name}`.`plati_od` < ? ", Date.today])}

end
