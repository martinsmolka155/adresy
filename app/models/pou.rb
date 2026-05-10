class Pou < Ruian
  belongs_to :orp, foreign_key: :orp_kod
  has_many :obce, foreign_key: :pou_kod
end