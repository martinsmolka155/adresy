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

class Typ::Okres < Typ
  has_many :obce, class_name: "Typ::Obec", primary_key: "kod", foreign_key: "okres_kod"
  belongs_to :kraj, class_name: "Typ::Kraj", primary_key: "kod", foreign_key: "kraj_kod"

  def vusc=(object)
    self.prirad_hodnotu(:vusc_kod, object[:kod])
  end

  def kraj=(object)
    self.prirad_hodnotu(:kraj_kod, object[:kod])
  end

  private
  def default_values
    self.nespravny ||= false
    self.zmena_grafiky ||= false
  end
end
