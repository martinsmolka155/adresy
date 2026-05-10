# == Schema Information
#
# Table name: rn_vusc
#
#  kod             :integer          default(0), not null, primary key
#  nazev           :string(32)
#  nespravny       :boolean
#  regsoudr_kod    :integer
#  id_trans_ruian  :integer
#  nuts_lau        :string(6)
#  plati_od        :date
#  nz_id_globalni  :integer
#  zmena_grafiky   :boolean
#  definicni_bod_x :integer
#  definicni_bod_y :integer
#  datum_vzniku    :date
#

class Vusc < Ruian
  has_many :okresy, class_name: Okres.name, primary_key: 'kod', foreign_key: 'vusc_kod'
  has_many :orp, foreign_key: :vusc_kod

  #default_scope {where(["`#{self.table_name}`.`plati_od` < ? ", Date.today])}

end
