# == Schema Information
#
# Table name: rn_obec
#
#  kod                   :integer          default(0), not null, primary key
#  nazev                 :string(48)
#  nespravny             :boolean
#  okres_kod             :integer
#  pou_kod               :integer
#  mluv_char_pad_2       :string(48)
#  mluv_char_pad_3       :string(48)
#  mluv_char_pad_4       :string(48)
#  mluv_char_pad_5       :string(48)
#  mluv_char_pad_6       :string(48)
#  mluv_char_pad_7       :string(48)
#  zmena_grafiky         :boolean
#  cleneni_sm_rozsah_kod :integer
#  cleneni_sm_typ_kod    :integer
#  status_kod            :integer
#  vlajka_text           :string(4000)
#  vlajka_obrazek        :binary(65535)
#  znak_text             :string(4000)
#  znak_obrazek          :binary(65535)
#  id_trans_ruian        :integer
#  plati_od              :date
#  nz_id_globalni        :integer
#  definicni_bod_x       :integer
#  definicni_bod_y       :integer
#  datum_vzniku          :date
#

class Obec < Ruian
  has_many :ulice, class_name: Ulice.name, primary_key: 'kod', foreign_key: 'obec_kod'
  has_many :casti_obce, class_name: CastObce.name, primary_key: 'kod', foreign_key: 'obec_kod'
  belongs_to :okres, class_name: Okres.name, primary_key: 'kod', foreign_key: 'okres_kod'
  has_many :stavebni_objekty, through: :casti_obce
  has_many :adresni_mista, through: :stavebni_objekty
  has_one :kraj, through: :okres
  has_one :vusc, through: :okres
  has_many :katastralni_uzemi, class_name: KatastralniUzemi.name, primary_key: 'kod', foreign_key: 'obec_kod'

  #default_scope {where(['`#{self.table_name}`.`plati_od` < ? ', Date.today])}
end

