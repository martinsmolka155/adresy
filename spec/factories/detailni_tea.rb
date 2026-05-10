#encoding: utf-8
#create_table "rn_detailni_tea", :id => false, :force => true do |t|
#  t.integer "kod"
#  t.integer "stavobj_kod"
#  t.boolean "nespravny"
#  t.integer "pocet_bytu"
#  t.integer "pocet_podlazi"
#  t.integer "druh_konstrukce_kod"
#  t.integer "pripoj_kanal_sit_kod"
#  t.integer "pripoj_plyn_kod"
#  t.integer "pripoj_vodovod_kod"
#  t.boolean "pripoj_el_energie"
#  t.integer "zpusob_vytapeni_kod"
#  t.integer "id_trans_ruian",       :limit => 8
#  t.date    "plati_od"
#  t.integer "nz_id_globalni",       :limit => 8
#end
#
#add_index "rn_detailni_tea", ["druh_konstrukce_kod"], :name => "druh_konstrukce_kod"
#add_index "rn_detailni_tea", ["id_trans_ruian"], :name => "id_trans_ruian"
#add_index "rn_detailni_tea", ["nz_id_globalni"], :name => "nz_id_globalni"
#add_index "rn_detailni_tea", ["pripoj_kanal_sit_kod"], :name => "pripoj_kanal_sit_kod"
#add_index "rn_detailni_tea", ["pripoj_plyn_kod"], :name => "pripoj_plyn_kod"
#add_index "rn_detailni_tea", ["pripoj_vodovod_kod"], :name => "pripoj_vodovod_kod"
#add_index "rn_detailni_tea", ["stavobj_kod"], :name => "stavobj_kod"
#add_index "rn_detailni_tea", ["zpusob_vytapeni_kod"], :name => "zpusob_vytapeni_kod"

FactoryBot.define do

  factory :TypDetailniTea, class: Typ::DetailniTea do

  end

end