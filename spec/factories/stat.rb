#encoding: utf-8
#create_table "rn_stat", :id => false, :force => true do |t|
#  t.integer "kod"
#  t.string  "nazev",           :limit => 32
#  t.boolean "nespravny"
#  t.integer "id_trans_ruian",  :limit => 8
#  t.string  "nuts_lau",        :limit => 6
#  t.date    "plati_od"
#  t.integer "nz_id_globalni",  :limit => 8
#  t.boolean "zmena_grafiky"
#  t.integer "definicni_bod_x"
#  t.integer "definicni_bod_y"
#end
#
#add_index "rn_stat", ["id_trans_ruian"], :name => "id_trans_ruian"
#add_index "rn_stat", ["nz_id_globalni"], :name => "nz_id_globalni"

FactoryBot.define do

  factory :TypStat, class: Typ::Stat do

  end

end