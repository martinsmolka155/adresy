# == Schema Information
#
# Table name: rn_detailni_tea_ad
#
#  dettean_kod   :integer          default(0), not null, primary key
#  adr_misto_kod :integer          default(0), not null
#

class Typ::DetailniTeaAd < Typ

  def self.primary_key
    return "dettean_kod"
  end
end
