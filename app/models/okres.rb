# == Schema Information
#
# Table name: rn_okres
#
#  kod             :integer          default(0), not null, primary key
#  nazev           :string(32)
#  nespravny       :boolean
#  vusc_kod        :integer
#  kraj_kod        :integer
#  id_trans_ruian  :integer
#  nuts_lau        :string(6)
#  plati_od        :date
#  nz_id_globalni  :integer
#  zmena_grafiky   :boolean
#  definicni_bod_x :integer
#  definicni_bod_y :integer
#  datum_vzniku    :date
#

class Okres < Ruian
  has_many :obce, class_name: Obec.name, primary_key: 'kod', foreign_key: 'okres_kod'
  belongs_to :kraj, class_name: Kraj.name, primary_key: 'kod', foreign_key: 'kraj_kod'
  belongs_to :vusc, class_name: Vusc.name, primary_key: 'kod', foreign_key: 'vusc_kod'
  #default_scope {where(['`#{self.table_name}`.`plati_od` < ? ', Date.today])}

end
