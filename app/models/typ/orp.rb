# == Schema Information
#
# Table name: rn_orp
#
#  kod              :integer          default(0), not null, primary key
#  nazev            :string(48)
#  nespravny        :boolean
#  vusc_kod         :integer
#  spravni_obec_kod :integer
#  id_trans_ruian   :integer
#  plati_od         :date
#  nz_id_globalni   :integer
#  zmena_grafiky    :boolean
#  definicni_bod_x  :integer
#  definicni_bod_y  :integer
#  datum_vzniku     :date
#

class Typ::Orp < Typ

  def vusc=(object)
    self.prirad_hodnotu(:vusc_kod, object[:kod])
  end

  private
  def default_values
    self.nespravny ||= false
    self.zmena_grafiky ||= false
  end
end
