# == Schema Information
#
# Table name: rn_katastralni_uzemi
#
#  kod             :integer          default(0), not null, primary key
#  nazev           :string(48)
#  nespravny       :boolean
#  obec_kod        :integer
#  ma_dkm          :boolean
#  mluv_char_pad_2 :string(48)
#  mluv_char_pad_3 :string(48)
#  mluv_char_pad_4 :string(48)
#  mluv_char_pad_5 :string(48)
#  mluv_char_pad_6 :string(48)
#  mluv_char_pad_7 :string(48)
#  rizeni_id       :integer
#  plati_od        :date
#  nz_id_globalni  :integer
#  id_trans_ruian  :integer
#  definicni_bod_x :integer
#  definicni_bod_y :integer
#  datum_vzniku    :date
#

class Typ::KatastralniUzemi < Typ

  def obec=(object)
    self.prirad_hodnotu(:obec_kod, object[:kod])
  end

  def existuje_digitalni_mapa=(object)
    self.prirad_hodnotu(:ma_dkm, object)
  end

  def ma_dkm=(object)
    super(object == Nastaveni::Aktualizace::Xml.true)
  end

  private
  def default_values
    self.nespravny ||= false
    self.ma_dkm ||= false
  end
end
