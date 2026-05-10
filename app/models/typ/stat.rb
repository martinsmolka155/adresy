# == Schema Information
#
# Table name: rn_stat
#
#  kod             :integer          default(0), not null, primary key
#  nazev           :string(32)
#  nespravny       :boolean
#  id_trans_ruian  :integer
#  nuts_lau        :string(6)
#  plati_od        :date
#  nz_id_globalni  :integer
#  zmena_grafiky   :boolean
#  definicni_bod_x :integer
#  definicni_bod_y :integer
#  datum_vzniku    :date
#

class Typ::Stat < Typ

  private
  def default_values
    self.nespravny ||= false
    self.zmena_grafiky ||= false
  end
end
