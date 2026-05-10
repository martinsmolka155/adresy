class Orp < Ruian
  belongs_to :vusc, foreign_key: :vusc_kod
  has_many :pou, foreign_key: :orp_kod
end