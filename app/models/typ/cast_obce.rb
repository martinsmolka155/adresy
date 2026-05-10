# == Schema Information
#
# Table name: rn_cast_obce
#
#  kod             :integer          default(0), not null, primary key
#  nazev           :string(48)
#  nespravny       :boolean
#  obec_kod        :integer
#  mluv_char_pad_2 :string(48)
#  mluv_char_pad_3 :string(48)
#  mluv_char_pad_4 :string(48)
#  mluv_char_pad_5 :string(48)
#  mluv_char_pad_6 :string(48)
#  mluv_char_pad_7 :string(48)
#  id_trans_ruian  :integer
#  zmena_grafiky   :boolean
#  plati_od        :date
#  nz_id_globalni  :integer
#  definicni_bod_x :integer
#  definicni_bod_y :integer
#  datum_vzniku    :date
#

class Typ::CastObce < Typ
  has_many :casti_obce, class_name: "Typ::StavebniObjekt", primary_key: "kod", foreign_key: "cobce_kod"
  belongs_to :obec, class_name: "Typ::Obec", primary_key: "kod", foreign_key: "obec_kod"

  def obec=(object)
    self.prirad_hodnotu(:obec_kod, object[:kod])
  end

  private
  def default_values
    self.nespravny ||= false
    self.zmena_grafiky ||= false
  end
end
