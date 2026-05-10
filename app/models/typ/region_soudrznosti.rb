# == Schema Information
#
# Table name: rn_region_soudrznosti
#
#  kod             :integer          default(0), not null, primary key
#  nazev           :string(32)
#  nespravny       :boolean
#  stat_kod        :integer
#  id_trans_ruian  :integer
#  nuts_lau        :string(6)
#  plati_od        :date
#  nz_id_globalni  :integer
#  zmena_grafiky   :boolean
#  definicni_bod_x :integer
#  definicni_bod_y :integer
#  datum_vzniku    :date
#

class Typ::RegionSoudrznosti < Typ

  def stat=(object)
    self.prirad_hodnotu(:stat_kod, object[:kod])
  end

  private
  def default_values
    self.nespravny ||= false
    self.zmena_grafiky ||= false
  end
end
