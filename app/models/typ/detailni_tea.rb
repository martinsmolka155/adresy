# == Schema Information
#
# Table name: rn_detailni_tea
#
#  kod                  :integer          default(0), not null, primary key
#  stavobj_kod          :integer
#  nespravny            :boolean
#  pocet_bytu           :integer
#  pocet_podlazi        :integer
#  druh_konstrukce_kod  :integer
#  pripoj_kanal_sit_kod :integer
#  pripoj_plyn_kod      :integer
#  pripoj_vodovod_kod   :integer
#  pripoj_el_energie    :boolean
#  zpusob_vytapeni_kod  :integer
#  id_trans_ruian       :integer
#  plati_od             :date
#  nz_id_globalni       :integer
#

class Typ::DetailniTea < Typ
  has_many :detailni_tea_ad, class_name: Typ::DetailniTeaAd.name, foreign_key: :dettean_kod, dependent: :destroy

  def pripojeni_kanalizace_kod=(object)
    self.prirad_hodnotu(:pripoj_kanal_sit_kod, object)
  end

  def pripojeni_plyn_kod=(object)
    self.prirad_hodnotu(:pripoj_plyn_kod, object)
  end

  def pripojeni_vodovod_kod=(object)
    self.prirad_hodnotu(:pripoj_vodovod_kod, object)
  end

  def adresni_misto_kod=(object)
    dta = Array.new
    if object[:kod].kind_of?(Array)
      object[:kod].each { |b|
        dta << Typ::DetailniTeaAd.vytvor_objekt({:adr_misto_kod => b, :dettean_kod => self.object_data[:kod]})
      }
    else
      dta << Typ::DetailniTeaAd.vytvor_objekt({:adr_misto_kod => object[:kod], :dettean_kod => self.object_data[:kod]})
    end
    dta.each { |z|
      self.inserts += z.inserts
    }
  end
end
