#encoding: utf-8
#create_table "rn_bonit_dily_parcel", :id => false, :force => true do |t|
#  t.integer "parcela_id",     :limit => 8, :default => 0, :null => false
#  t.integer "bpej_kod",                    :default => 0, :null => false
#  t.integer "vymera"
#  t.integer "id_trans_ruian", :limit => 8
#  t.integer "rizeni_id",      :limit => 8
#end
#
#add_index "rn_bonit_dily_parcel", ["id_trans_ruian"], :name => "id_trans_ruian"

FactoryBot.define do

  factory :TypBonitDilyParcel, class: Typ::BonitDilyParcel do

  end

end