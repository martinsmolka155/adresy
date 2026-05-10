# == Schema Information
#
# Table name: rn_kraj
#
#  kod             :integer          default(0), not null, primary key
#  nazev           :string(32)
#  nespravny       :boolean
#  stat_kod        :integer
#  id_trans_ruian  :integer
#  plati_od        :date
#  nz_id_globalni  :integer
#  zmena_grafiky   :boolean
#  definicni_bod_x :integer
#  definicni_bod_y :integer
#  datum_vzniku    :date
#

class Kraj < Ruian
  has_many :okresy, class_name: Okres.name, primary_key: 'kod', foreign_key: 'kraj_kod'

  #default_scope {where(["`#{self.table_name}`.`plati_od` < ? ", Date.today])}

end
