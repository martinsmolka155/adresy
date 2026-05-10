# == Schema Information
#
# Table name: zrusene_prvky
#
#  id            :integer          not null, primary key
#  typ_prvku     :string(255)
#  id_prvku      :integer
#  datum_zruseni :date
#

class ZrusenyPrvek < ApplicationRecord
  paginates_per 100

  def self.create(*args)
    return true if args[0][:id_prvku].blank?
    super(*args)
  end

  scope :typ_am, -> { where(typ_prvku: 'Typ::AdresniMisto') }
  scope :typ_pa, -> { where(typ_prvku: 'Typ::Parcela') }
  scope :typ_so, -> { where(typ_prvku: 'Typ::StavebniObjekt') }
  scope :id_prvku, -> (id_p) { where(id_prvku: id_p) }

  scope :between_10_dni, -> (oddata) { where('datum_zruseni BETWEEN ? AND ?', oddata, 10.days.since(oddata)) }
end
