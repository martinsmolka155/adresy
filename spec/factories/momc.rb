#encoding: utf-8
#create_table "rn_momc", :id => false, :force => true do |t|
#  t.integer "kod"
#  t.string  "nazev",           :limit => 48
#  t.boolean "nespravny"
#  t.integer "obec_kod"
#  t.integer "mop_kod"
#  t.integer "spravobv_kod"
#  t.string  "mluv_char_pad_2", :limit => 48
#  t.string  "mluv_char_pad_3", :limit => 48
#  t.string  "mluv_char_pad_4", :limit => 48
#  t.string  "mluv_char_pad_5", :limit => 48
#  t.string  "mluv_char_pad_6", :limit => 48
#  t.string  "mluv_char_pad_7", :limit => 48
#  t.boolean "zmena_grafiky"
#  t.string  "vlajka_text",     :limit => 4000
#  t.binary  "vlajka_obrazek"
#  t.string  "znak_text",       :limit => 4000
#  t.binary  "znak_obrazek"
#  t.integer "id_trans_ruian",  :limit => 8
#  t.date    "plati_od"
#  t.integer "nz_id_globalni",  :limit => 8
#  t.integer "definicni_bod_x"
#  t.integer "definicni_bod_y"
#end
#
#add_index "rn_momc", ["id_trans_ruian"], :name => "id_trans_ruian"
#add_index "rn_momc", ["mop_kod"], :name => "mop_kod"
#add_index "rn_momc", ["nz_id_globalni"], :name => "nz_id_globalni"
#add_index "rn_momc", ["obec_kod"], :name => "obec_kod"
#add_index "rn_momc", ["spravobv_kod"], :name => "spravobv_kod"

FactoryBot.define do

  factory :TypMomc, class: Typ::Momc do

  end

end