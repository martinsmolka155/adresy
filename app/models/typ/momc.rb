# == Schema Information
#
# Table name: rn_momc
#
#  kod             :integer          default(0), not null, primary key
#  nazev           :string(48)
#  nespravny       :boolean
#  obec_kod        :integer
#  mop_kod         :integer
#  spravobv_kod    :integer
#  mluv_char_pad_2 :string(48)
#  mluv_char_pad_3 :string(48)
#  mluv_char_pad_4 :string(48)
#  mluv_char_pad_5 :string(48)
#  mluv_char_pad_6 :string(48)
#  mluv_char_pad_7 :string(48)
#  zmena_grafiky   :boolean
#  vlajka_text     :string(4000)
#  vlajka_obrazek  :binary(65535)
#  znak_text       :string(4000)
#  znak_obrazek    :binary(65535)
#  id_trans_ruian  :integer
#  plati_od        :date
#  nz_id_globalni  :integer
#  definicni_bod_x :integer
#  definicni_bod_y :integer
#  datum_vzniku    :date
#

class Typ::Momc < Typ

  def mop=(object)
    self.prirad_hodnotu(:mop_kod, object[:kod])
  end

  def obec=(object)
    self.prirad_hodnotu(:obec_kod, object[:kod])
  end

  def spravni_obvod=(object)
    self.prirad_hodnotu(:spravobv_kod, object[:kod])
  end

  private
  def default_values
    self.nespravny ||= false
  end
end
