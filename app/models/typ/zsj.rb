# == Schema Information
#
# Table name: rn_zsj
#
#  kod               :integer          default(0), not null, primary key
#  nazev             :string(48)
#  nespravny         :boolean
#  katuz_kod         :integer
#  charakter_zsj_kod :integer
#  mluv_char_pad_2   :string(48)
#  mluv_char_pad_3   :string(48)
#  mluv_char_pad_4   :string(48)
#  mluv_char_pad_5   :string(48)
#  mluv_char_pad_6   :string(48)
#  mluv_char_pad_7   :string(48)
#  vymera            :integer
#  plati_od          :date
#  zmena_grafiky     :boolean
#  nz_id_globalni    :integer
#  id_trans_ruian    :integer
#  definicni_bod_x   :integer
#  definicni_bod_y   :integer
#  datum_vzniku      :date
#

class Typ::Zsj < Typ

  def katastralni_uzemi=(object)
    self.prirad_hodnotu(:katuz_kod, object[:kod])
  end

  private
  def default_values
    self.nespravny ||= false
    self.zmena_grafiky ||= false
  end
end
