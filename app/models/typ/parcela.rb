# == Schema Information
#
# Table name: rn_parcela
#
#  id                 :integer          default(0), not null, primary key
#  nespravny          :boolean
#  katuz_kod          :integer
#  druh_pozemku_kod   :integer
#  druh_cislovani_kod :integer
#  kmenove_cislo      :integer
#  poddeleni_cisla    :integer
#  vymera_parcely     :integer
#  id_trans_ruian     :integer
#  zpusob_vyu_poz_kod :integer
#  rizeni_id          :integer
#  plati_od           :date
#  definicni_bod_x    :integer
#  definicni_bod_y    :integer
#

class Typ::Parcela < Typ
  has_many :bonit_dily_parcel, class_name: Typ::BonitDilyParcel.name, foreign_key: :parcela_id, dependent: :destroy
  has_many :zpusob_ochrany_pozemku, class_name: Typ::ZpusobOchranyPozemku.name, foreign_key: :parcela_id, dependent: :destroy

  def self.primary_key
    return "id"
  end

  def katastralni_uzemi=(object)
    self.prirad_hodnotu(:katuz_kod, object[:kod])
  end

  def zpusoby_vyuziti_pozemku=(object)
    self.prirad_hodnotu(:zpusob_vyu_poz_kod, object)
  end

  def pododdeleni_cisla=(object)
    self.prirad_hodnotu(:poddeleni_cisla, object)
  end

  def bonitovane_dily=(object)
    bd = object[:bonitovany_dil]
    h = {:parcela_id => self.object_data[:id]}
    bdp = Array.new
    if bd.kind_of?(Array)
      bd.each { |b|
        bdp << Typ::BonitDilyParcel.vytvor_objekt(b.merge(h))
      }
    else
      bdp << Typ::BonitDilyParcel.vytvor_objekt(bd.merge(h))
    end
    bdp.each { |b|
      self.inserts += b.inserts
    }
  end

  def zpusoby_ochrany_pozemku=(object)
    bd = object[:zpusob_ochrany]
    h = {:parcela_id => self.object_data[:id]}
    zop = Array.new
    if bd.kind_of?(Array)
      bd.each { |b|
        zop << Typ::ZpusobOchranyPozemku.vytvor_objekt(b.merge(h))
      }
    else
      zop << Typ::ZpusobOchranyPozemku.vytvor_objekt(bd.merge(h))
    end

    zop.each { |z|
      self.inserts += z.inserts
    }
  end

  def self.delete_dependency(id)
    safe_id = id.to_i
    deletes = Array.new
    deletes << "DELETE FROM `#{Typ::BonitDilyParcel.table_name}` WHERE `#{Typ::BonitDilyParcel.primary_key}` = #{safe_id}"
    deletes << "DELETE FROM `#{Typ::ZpusobOchranyPozemku.table_name}` WHERE `#{Typ::ZpusobOchranyPozemku.primary_key}` = #{safe_id}"
    return deletes
  end

  private
  def default_values
    self.nespravny ||= false
  end
end
