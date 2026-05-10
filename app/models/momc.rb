class Momc < Ruian
  belongs_to :obec, foreign_key: :obec_kod
  has_many :stavebni_objekty, foreign_key: :momc_kod
  has_one :index_momc_cast_obce, class_name: IndexMomcCastiObce.name, foreign_key: :momc_kod
  has_many :casti_obce, through: :index_momc_cast_obce, source: :cast_obce
end