#encoding: utf-8
#create_table "rn_region_soudrznosti", :id => false, :force => true do |t|
#  t.integer "kod"
#  t.string  "nazev",           :limit => 32
#  t.boolean "nespravny"
#  t.integer "stat_kod"
#  t.integer "id_trans_ruian",  :limit => 8
#  t.string  "nuts_lau",        :limit => 6
#  t.date    "plati_od"
#  t.integer "nz_id_globalni",  :limit => 8
#  t.boolean "zmena_grafiky"
#  t.integer "definicni_bod_x"
#  t.integer "definicni_bod_y"
#end
#
#add_index "rn_region_soudrznosti", ["id_trans_ruian"], :name => "id_trans_ruian"
#add_index "rn_region_soudrznosti", ["nz_id_globalni"], :name => "nz_id_globalni"
#add_index "rn_region_soudrznosti", ["stat_kod"], :name => "stat_kod"

FactoryBot.define do

  factory :TypRegionSoudrznosti, class: Typ::RegionSoudrznosti do

  end

end