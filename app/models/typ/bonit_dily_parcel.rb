# == Schema Information
#
# Table name: rn_bonit_dily_parcel
#
#  parcela_id     :integer          default(0), not null, primary key
#  bpej_kod       :integer          default(0), not null
#  vymera         :integer
#  id_trans_ruian :integer
#  rizeni_id      :integer
#

class Typ::BonitDilyParcel < Typ

  def self.primary_key
    return "parcela_id"
  end

  alias :id_transkace= :id_transakce=

  def bonitovana_jednotka_kod=(object)
    self.prirad_hodnotu(:bpej_kod, object)
  end
end
