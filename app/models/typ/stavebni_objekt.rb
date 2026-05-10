# == Schema Information
#
# Table name: rn_stavebni_objekt
#
#  kod                      :integer          default(0), not null, primary key
#  nespravny                :boolean
#  identifikacni_parcela_id :integer
#  momc_kod                 :integer
#  cobce_kod                :integer
#  budova_id                :integer
#  dokonceni                :date
#  je_vytah_kod             :integer
#  zmena_grafiky            :boolean
#  druh_konstrukce_kod      :integer
#  zmena_detailu            :boolean
#  obestaveny_prostor       :integer
#  pocet_bytu               :integer
#  pocet_podlazi            :integer
#  podlahova_plocha         :integer
#  pripoj_el_energie        :boolean
#  pripoj_kanal_sit_kod     :integer
#  pripoj_plyn_kod          :integer
#  pripoj_vodovod_kod       :integer
#  typ_kod                  :integer
#  zastavena_plocha         :integer
#  zpusob_vytapeni_kod      :integer
#  zpusob_vyuziti_kod       :integer
#  id_trans_ruian           :integer
#  plati_od                 :date
#  nz_id_globalni           :integer
#  definicni_bod_x          :integer
#  definicni_bod_y          :integer
#

class Typ::StavebniObjekt < Typ
  has_many :detailni_tea, class_name: Typ::DetailniTea.name, foreign_key: :stavobj_kod, dependent: :destroy
  has_many :zpusob_ochrany_objektu, class_name: Typ::ZpusobOchranyObjektu.name, foreign_key: :stavobj_kod, dependent: :destroy
  has_many :stavebni_objekt_cd, class_name: Typ::StavebniObjektCd.name, foreign_key: :kod, dependent: :destroy
  has_one :adresni_misto, class_name: "Typ::AdresniMisto", primary_key: "kod", foreign_key: "stavobj_kod"
  belongs_to :cast_obce, class_name: "Typ::CastObce", primary_key: "kod", foreign_key: "cobce_kod"

  def identifikacni_parcela=(object)
    self.prirad_hodnotu(:identifikacni_parcela_id, object[:id])
  end

  def typ_stavebniho_objektu_kod=(object)
    self.prirad_hodnotu(:typ_id, object)
  end

  def iskn_budova_id=(object)
    self.prirad_hodnotu(:budova_id, object)
  end

  def typ_id=(object)
    self.prirad_hodnotu(:typ_kod, object)
  end

  def cast_obce=(object)
    self.prirad_hodnotu(:cobce_kod, object[:kod])
  end

  def zmena_detailu=(object)
    super(object == Nastaveni::Aktualizace::Xml.true)
  end

  def momc=(object)
    self.prirad_hodnotu(:momc_kod, object[:kod])
  end

  def detailni_tea=(object)
    bd = object[:detailni_tea]
    h = {:stavobj_kod => self.object_data[:kod]}
    dt = Array.new
    if bd.kind_of?(Array)
      bd.each { |b|
        dt << Typ::DetailniTea.vytvor_objekt(b.merge(h))
      }
    else
      dt << Typ::DetailniTea.vytvor_objekt(bd.merge(h))
    end

    dt.each { |d|
      self.inserts += d.inserts
    }
  end

  def zpusoby_ochrany=(object)
    bd = object[:zpusob_ochrany]
    h = {:stavobj_kod => self.object_data[:kod]}
    zoo = Array.new
    if bd.kind_of?(Array)
      bd.each { |b|
        zoo << Typ::ZpusobOchranyObjektu.vytvor_objekt(b.merge(h))
      }
    else
      zoo << Typ::ZpusobOchranyObjektu.vytvor_objekt(bd.merge(h))
    end
    zoo.each { |z|
      self.inserts += z.inserts
    }
  end

  def pripojeni_kanalizace_kod=(object)
    self.prirad_hodnotu(:pripoj_kanal_sit_kod, object)
  end

  def pripojeni_plyn_kod=(object)
    self.prirad_hodnotu(:pripoj_plyn_kod, object)
  end

  def pripojeni_vodovod_kod=(object)
    self.prirad_hodnotu(:pripoj_vodovod_kod, object)
  end

  def vybaveni_vytahem_kod=(object)
    self.prirad_hodnotu(:je_vytah_kod, object)
  end

  def cisla_domovni=(object)
    h = {:kod => self.object_data[:kod], :cobce_kod => self.object_data[:cast_obce][:kod]}
    soc = Array.new
    if object[:cislo_domovni].kind_of?(Array)
      object[:cislo_domovni].each { |b|
        soc << Typ::StavebniObjektCd.vytvor_objekt({:cislo_domovni => b}.merge(h))
      }
    else
      soc << Typ::StavebniObjektCd.vytvor_objekt(object.merge(h))
    end
    soc.each { |z|
      self.inserts += z.inserts
    }
  end

  def self.delete_dependency(id)
    safe_id = id.to_i
    deletes = Array.new
    deletes << "DELETE FROM `#{Typ::DetailniTeaAd.table_name}` WHERE `#{Typ::DetailniTeaAd.primary_key}` = #{safe_id}"
    deletes << "DELETE FROM `#{Typ::DetailniTea.table_name}` WHERE `#{Typ::DetailniTea.primary_key}` = #{safe_id}"
    deletes << "DELETE FROM `#{Typ::ZpusobOchranyObjektu.table_name}` WHERE `#{Typ::ZpusobOchranyObjektu.primary_key}` = #{safe_id}"
    deletes << "DELETE FROM `#{Typ::StavebniObjektCd.table_name}` WHERE `#{Typ::StavebniObjektCd.primary_key}` = #{safe_id}"
    return deletes
  end

  private
  def default_values
    self.nespravny ||= false
    self.zmena_grafiky ||= false
    self.zmena_detailu ||= false
  end
end
