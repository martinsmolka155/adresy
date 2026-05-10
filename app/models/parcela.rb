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

class Parcela < Ruian
  belongs_to :katastralni_uzemi, class_name: KatastralniUzemi.name, primary_key: 'kod', foreign_key: 'katuz_kod'

  scope :validace, -> (katastralni_uzemi, parcela) do
    kmenove_cislo, poddeleni_cisla = parcela.split('/') if parcela.present?
    qry = joins(:katastralni_uzemi).merge(KatastralniUzemi.vybrane_uzemi(katastralni_uzemi))
    qry = qry.where(kmenove_cislo: kmenove_cislo) if kmenove_cislo.present?
    qry = qry.where(poddeleni_cisla: poddeleni_cisla) if poddeleni_cisla.present?
    qry
  end

  scope :parcely_podle_katuz, -> (cislo_parcely, katastralni_uzemi) do
    kmenove_cislo, poddeleni_cisla = cislo_parcely.split('/')
    qry = order(Arel.sql("abs(kmenove_cislo - #{kmenove_cislo.to_i})")).order(plati_od: :desc)
    qry = qry.where('kmenove_cislo like ?', kmenove_cislo + '%') if kmenove_cislo.present?
    qry = qry.where(poddeleni_cisla: poddeleni_cisla) if poddeleni_cisla.present?
    qry = qry.joins(:katastralni_uzemi).merge(KatastralniUzemi.vybrane_uzemi(katastralni_uzemi))
    qry
  end

  def self.primary_key
    return :id
  end

  AC_KATASTRALNI_UZEMI = 1
  AC_PARCELA = 2

  def autocompleter(typ = nil, hodnota = nil, zavislost = nil, size = nil)
    typ = typ.to_i
    if typ == AC_KATASTRALNI_UZEMI
      vysledek = hledej_podle_katastralniho_uzemi(hodnota)
    elsif typ == AC_PARCELA
      vysledek = hledej_podle_parcely(hodnota, zavislost)
    end
    return Ruian.udelej_pole_hashu(vysledek, size)
  end



  private
  def hledej_podle_katastralniho_uzemi(katuz)
    # Column name comes from an allowlist (boolean check), not raw user input — safe to interpolate
    co = (is_number? katuz) ? 'kod' : 'nazev'
    vysledek = KatastralniUzemi.select("#{KatastralniUzemi.table_name}.kod AS kod_katastralniho_uzemi, #{KatastralniUzemi.table_name}.nazev AS nazev_katastralniho_uzemi")
    .where("#{KatastralniUzemi.table_name}.#{co} LIKE ?", "#{katuz}%")
    .order("#{KatastralniUzemi.table_name}.kod")
    return vysledek
  end

  def hledej_podle_parcely(parcela, katuz)
    parcela = parcela.to_s
    if parcela.include?('/')
      parcelni_cisla = parcela.split('/')
      kmenove_cislo = parcelni_cisla.shift
      poddeleni_cislo = parcelni_cisla.shift
    else
      kmenove_cislo = parcela
      poddeleni_cislo = nil
    end

    vysledek = Parcela.select("#{Parcela.table_name}.id AS id_parcely")
    .select("#{Parcela.table_name}.kmenove_cislo")
    .select("#{Parcela.table_name}.poddeleni_cisla")
    .where("#{Parcela.table_name}.katuz_kod = ?", katuz)
    .order("#{Parcela.table_name}.kmenove_cislo")
    .order("#{Parcela.table_name}.poddeleni_cisla")

    if parcela.include?('/') && poddeleni_cislo.blank?
      vysledek = vysledek.where("#{Parcela.table_name}.kmenove_cislo LIKE ?", kmenove_cislo)
      vysledek = vysledek.where("#{Parcela.table_name}.poddeleni_cisla IS NOT NULL")
    else
      vysledek = vysledek.where("#{Parcela.table_name}.kmenove_cislo LIKE ?", "#{kmenove_cislo}%")
    end

    unless poddeleni_cislo.blank?
      vysledek = vysledek.where("#{Parcela.table_name}.poddeleni_cisla LIKE ?", "#{poddeleni_cislo}%")
    end

    return vysledek
  end

  private
  def is_number? string
    true if Float(string) rescue false
  end

end
