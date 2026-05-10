# == Schema Information
#
# Table name: rn_cast_obce
#
#  kod             :integer          default(0), not null, primary key
#  nazev           :string(48)
#  nespravny       :boolean
#  obec_kod        :integer
#  mluv_char_pad_2 :string(48)
#  mluv_char_pad_3 :string(48)
#  mluv_char_pad_4 :string(48)
#  mluv_char_pad_5 :string(48)
#  mluv_char_pad_6 :string(48)
#  mluv_char_pad_7 :string(48)
#  id_trans_ruian  :integer
#  zmena_grafiky   :boolean
#  plati_od        :date
#  nz_id_globalni  :integer
#  definicni_bod_x :integer
#  definicni_bod_y :integer
#  datum_vzniku    :date
#

class CastObce < Ruian
  has_many :stavebni_objekty, class_name: StavebniObjekt.name, primary_key: 'kod', foreign_key: 'cobce_kod'
  belongs_to :obec, class_name: Obec.name, primary_key: 'kod', foreign_key: 'obec_kod'
  has_many :adresni_mista, through: :stavebni_objekty
  has_many :ulice, through: :obec
  has_one :okres, through: :obec

  #default_scope {where(["`#{self.table_name}`.`plati_od` < ? ", Date.today])}

  # metoda pro zjisteni vsech psc k casti obce
  def vsechna_psc
    pscs = []
    self.stavebni_objekty.includes(:adresni_misto).each do |so|
      pscs << so.adresni_misto.adrp_psc
      pscs.uniq!
    end
    pscs.to_s
  end
end
