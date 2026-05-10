#encoding: utf-8
#create_table "rn_pou", :id => false, :force => true do |t|
#  t.integer "kod"
#  t.string  "nazev",            :limit => 48
#  t.boolean "nespravny"
#  t.integer "orp_kod"
#  t.integer "spravni_obec_kod"
#  t.integer "id_trans_ruian",   :limit => 8
#  t.date    "plati_od"
#  t.integer "nz_id_globalni",   :limit => 8
#  t.boolean "zmena_grafiky"
#  t.integer "definicni_bod_x"
#  t.integer "definicni_bod_y"
#end
#
#add_index "rn_pou", ["id_trans_ruian"], :name => "id_trans_ruian"
#add_index "rn_pou", ["nz_id_globalni"], :name => "nz_id_globalni"
#add_index "rn_pou", ["orp_kod"], :name => "orp_kod"
#add_index "rn_pou", ["spravni_obec_kod"], :name => "spravni_obec_kod"

FactoryBot.define do

  factory :TypPou, class: Typ::Pou do

  end

end