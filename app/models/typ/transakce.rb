# == Schema Information
#
# Table name: rn_transakce
#
#  id      :integer          not null, primary key
#  zapsano :datetime         not null
#

class Typ::Transakce < Typ

  def self.primary_key
    return "id"
  end
end
