# == Schema Information
#
# Table name: rn_adresni_misto
#
#  kod                      :integer          default(0), not null, primary key
#  nespravny                :boolean
#  adrp_psc                 :integer
#  ulice_kod                :integer
#  stavobj_kod              :integer
#  cislo_domovni            :integer
#  cislo_orientacni_hodnota :integer
#  cislo_orientacni_pismeno :string(1)
#  id_trans_ruian           :integer
#  plati_od                 :date
#  zmena_grafiky            :boolean
#  nz_id_globalni           :integer
#  definicni_bod_x          :integer
#  definicni_bod_y          :integer
#  vo_kod                   :integer
#

class Typ::AdresniMisto < Typ
  #belongs_to :ulice, primary_key: "kod", foreign_key: "ulice_kod", class_name: "Typ::Ulice"
  belongs_to :ulice, class_name: "Typ::Ulice", primary_key: "kod", foreign_key: "ulice_kod"
  belongs_to :stavebni_objekt, class_name: "Typ::StavebniObjekt", primary_key: "kod", foreign_key: "stavobj_kod"

  def psc=(object)
    self.prirad_hodnotu(:adrp_psc, object)
  end

  def stavebni_objekt=(object)
    self.prirad_hodnotu(:stavobj_kod, object[:kod])
  end

  def ulice=(object)
    self.prirad_hodnotu(:ulice_kod, object[:kod])
  end

  def cislo_orientacni=(object)
    self.prirad_hodnotu(:cislo_orientacni_hodnota, object)
  end

  def geometrie=(object)
    self.definicni_bod = object[:definicni_bod][:adresni_bod]
  end

  private
  def default_values
    self.nespravny ||= false
    self.zmena_grafiky ||= false
  end
end
