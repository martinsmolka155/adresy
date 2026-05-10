# == Schema Information
#
# Table name: rn_zpusob_ochrany_pozemku
#
#  zpusob_ochrany_kod :integer          default(0), not null
#  parcela_id         :integer          default(0), not null, primary key
#  id_trans_ruian     :integer
#  rizeni_id          :integer
#

class Typ::ZpusobOchranyPozemku < Typ

  def self.primary_key
    return "parcela_id"
  end

  def kod=(object)
    self.prirad_hodnotu(:zpusob_ochrany_kod, object)
  end
end
