# == Schema Information
#
# Table name: rn_obec
#
#  kod                   :integer          default(0), not null, primary key
#  nazev                 :string(48)
#  nespravny             :boolean
#  okres_kod             :integer
#  pou_kod               :integer
#  mluv_char_pad_2       :string(48)
#  mluv_char_pad_3       :string(48)
#  mluv_char_pad_4       :string(48)
#  mluv_char_pad_5       :string(48)
#  mluv_char_pad_6       :string(48)
#  mluv_char_pad_7       :string(48)
#  zmena_grafiky         :boolean
#  cleneni_sm_rozsah_kod :integer
#  cleneni_sm_typ_kod    :integer
#  status_kod            :integer
#  vlajka_text           :string(4000)
#  vlajka_obrazek        :binary(65535)
#  znak_text             :string(4000)
#  znak_obrazek          :binary(65535)
#  id_trans_ruian        :integer
#  plati_od              :date
#  nz_id_globalni        :integer
#  definicni_bod_x       :integer
#  definicni_bod_y       :integer
#  datum_vzniku          :date
#

class Typ::Obec < Typ
  has_many :ulice, class_name: "Typ::Ulice", primary_key: "kod", foreign_key: "obec_kod"
  has_many :casti_obce, class_name: "Typ::CastObce", primary_key: "kod", foreign_key: "obec_kod"
  belongs_to :okres, class_name: "Typ::Okres", primary_key: "kod", foreign_key: "okres_kod"

  def okres=(object)
    self.prirad_hodnotu(:okres_kod, object[:kod])
  end

  def pou=(object)
    self.prirad_hodnotu(:pou_kod, object[:kod])
  end

  private
  def default_values
    self.nespravny ||= false
    self.zmena_grafiky ||= false
  end
end

