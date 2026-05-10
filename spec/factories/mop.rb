#encoding: utf-8
#create_table "rn_mop", :id => false, :force => true do |t|
#  t.integer "kod"
#  t.string  "nazev",           :limit => 32
#  t.boolean "nespravny"
#  t.integer "obec_kod"
#  t.integer "id_trans_ruian",  :limit => 8
#  t.date    "plati_od"
#  t.integer "nz_id_globalni",  :limit => 8
#  t.boolean "zmena_grafiky"
#  t.integer "definicni_bod_x"
#  t.integer "definicni_bod_y"
#end
#
#add_index "rn_mop", ["id_trans_ruian"], :name => "id_trans_ruian"
#add_index "rn_mop", ["nz_id_globalni"], :name => "nz_id_globalni"
#add_index "rn_mop", ["obec_kod"], :name => "obec_kod"

FactoryBot.define do

  factory :TypMop, class: Typ::Mop do

  end

end