# == Schema Information
#
# Table name: rn_ulice
#
#  kod            :integer          default(0), not null, primary key
#  nazev          :string(48)
#  nespravny      :boolean
#  obec_kod       :integer
#  id_trans_ruian :integer
#  plati_od       :date
#  nz_id_globalni :integer
#  zmena_grafiky  :boolean
#

class Typ::Ulice < Typ
  has_many :adresni_mista, class_name: "Typ::AdresniMisto", primary_key: "kod", foreign_key: "ulice_kod"
  belongs_to :obec, class_name: "Typ::Obec", primary_key: "kod", foreign_key: "obec_kod"

  def obec=(object)
    self.prirad_hodnotu(:obec_kod, object[:kod])
  end

  private
  def default_values
    self.nespravny ||= false
    self.zmena_grafiky ||= false
  end
end
