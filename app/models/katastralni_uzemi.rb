# == Schema Information
#
# Table name: rn_katastralni_uzemi
#
#  kod             :integer          default(0), not null, primary key
#  nazev           :string(48)
#  nespravny       :boolean
#  obec_kod        :integer
#  ma_dkm          :boolean
#  mluv_char_pad_2 :string(48)
#  mluv_char_pad_3 :string(48)
#  mluv_char_pad_4 :string(48)
#  mluv_char_pad_5 :string(48)
#  mluv_char_pad_6 :string(48)
#  mluv_char_pad_7 :string(48)
#  rizeni_id       :integer
#  plati_od        :date
#  nz_id_globalni  :integer
#  id_trans_ruian  :integer
#  definicni_bod_x :integer
#  definicni_bod_y :integer
#  datum_vzniku    :date
#

class KatastralniUzemi < Ruian
  belongs_to :obec, class_name: Obec.name, primary_key: 'kod', foreign_key: 'obec_kod'
  has_many :parcely, class_name: Parcela.name, primary_key: 'kod', foreign_key: 'katuz_kod'

  scope :vybrane_uzemi, -> (katuz) do
    cislo = katuz.to_i
    case cislo
    when 0 then where(nazev: katuz)
    when 500_000..599_999 then where(obec_kod: cislo)
    else where(kod: cislo)
    end
    # if (is_number? katuz)
    #   where(kod: katuz)
    # else
    #   where(nazev: katuz)
    # end
  end

  scope :podle_kodu, -> (cislo) do
    where("kod LIKE ?", cislo + '%') if cislo.present?
  end

  scope :podle_nazvu, -> (nazev) do
    where("nazev LIKE ?", nazev + '%') if nazev.present?
  end

  scope :presne_podle_kodu, -> (cislo) do
    where(kod: cislo) if cislo.present?
  end

  scope :presne_podle_nazvu, -> (nazev) do
    where(nazev: nazev) if nazev.present?
  end

  scope :parcely_podle_kodu, -> (cislo) do
    if cislo.present?
      kmenove_cislo, poddeleni_cisla = cislo.split('/')
      qry = joins(:parcely)
      qry = qry.where(rn_parcela: {kmenove_cislo: kmenove_cislo}) if kmenove_cislo.present?
      qry = qry.where(rn_parcela: {poddeleni_cisla: poddeleni_cisla}) if poddeleni_cisla.present?
      qry
    end
  end


  def self.is_number? string
    true if Float(string) rescue false
  end
end
