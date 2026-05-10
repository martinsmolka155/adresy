# == Schema Information
#
# Table name: rn_zpusob_ochrany_objektu
#
#  stavobj_kod        :integer          default(0), not null, primary key
#  zpusob_ochrany_kod :integer          default(0), not null
#  id_trans_ruian     :integer
#  rizeni_id          :integer
#

class Typ::ZpusobOchranyObjektu < Typ

  def self.primary_key
    return "stavobj_kod"
  end

  def kod=(object)
    self.prirad_hodnotu(:zpusob_ochrany_kod, object)
  end
end
