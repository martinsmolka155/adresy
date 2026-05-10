# == Schema Information
#
# Table name: rn_hlavicka
#
#  id               :integer          not null, primary key
#  typ_zaznamu      :string(20)       not null
#  typ_davky        :string(20)       not null
#  typ_souboru      :string(7)        not null
#  datum            :datetime         not null
#  transakce_od     :integer
#  transakce_do     :integer
#  predchozi_soubor :string(50)
#  nynejsi_soubor   :string(50)
#  plny_soubor      :string(50)
#  verze_vfr        :decimal(17, 2)   not null
#

class Typ::Hlavicka < Typ
  belongs_to :trans_od, class_name: Typ::Transakce.name, foreign_key: :transakce_od, primary_key: :id
  belongs_to :trans_do, class_name: Typ::Transakce.name, foreign_key: :transakce_do, primary_key: :id

  def self.vytvor_objekt(object_data)
    super(object_data, self.where(:transakce_od => object_data[:transakce_od][:id], :transakce_do => object_data[:transakce_do][:id]).first || self.new, false)
  end

  def self.primary_key
    return "id"
  end

  def transakce_od=(object)
    t = Typ::Transakce.vytvor_objekt(object)
    self[:transakce_od] = t.id
    self.inserts += t.inserts
  end
  alias :trasakce_od= :transakce_od=

  def transakce_do=(object)
    t = Typ::Transakce.vytvor_objekt(object)
    self[:transakce_do] = t.id
    self.inserts += t.inserts
  end

  def self.delete_dependency(id)
    deletes = Array.new
    deletes << "DELETE FROM `#{Typ::Transakce.table_name}` WHERE `#{Typ::Transakce.primary_key}` = #{id.to_i}"
    return deletes
  end
end
