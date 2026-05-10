# == Schema Information
#
# Table name: rn_spravni_obvod
#
#  kod              :integer          default(0), not null, primary key
#  nazev            :string(32)
#  nespravny        :boolean
#  obec_kod         :integer
#  spravni_momc_kod :integer
#  id_trans_ruian   :integer
#  plati_od         :date
#  nz_id_globalni   :integer
#  zmena_grafiky    :boolean
#  definicni_bod_x  :integer
#  definicni_bod_y  :integer
#  datum_vzniku     :date
#

class Typ::SpravniObvod < Typ

  def obec=(object)
    self.prirad_hodnotu(:obec_kod, object[:kod])
  end

  private
  def default_values
    self.nespravny ||= false
    self.zmena_grafiky ||= false
  end
end
