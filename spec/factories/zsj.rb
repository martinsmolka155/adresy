#encoding: utf-8
#create_table "rn_zsj", :id => false, :force => true do |t|
#  t.integer "kod"
#  t.string  "nazev",             :limit => 48
#  t.boolean "nespravny"
#  t.integer "katuz_kod"
#  t.integer "charakter_zsj_kod"
#  t.string  "mluv_char_pad_2",   :limit => 48
#  t.string  "mluv_char_pad_3",   :limit => 48
#  t.string  "mluv_char_pad_4",   :limit => 48
#  t.string  "mluv_char_pad_5",   :limit => 48
#  t.string  "mluv_char_pad_6",   :limit => 48
#  t.string  "mluv_char_pad_7",   :limit => 48
#  t.integer "vymera",            :limit => 8
#  t.date    "plati_od"
#  t.boolean "zmena_grafiky"
#  t.integer "nz_id_globalni",    :limit => 8
#  t.integer "id_trans_ruian",    :limit => 8
#  t.integer "definicni_bod_x"
#  t.integer "definicni_bod_y"
#end
#
#add_index "rn_zsj", ["charakter_zsj_kod"], :name => "charakter_zsj_kod"
#add_index "rn_zsj", ["id_trans_ruian"], :name => "id_trans_ruian"
#add_index "rn_zsj", ["katuz_kod"], :name => "katuz_kod"
#add_index "rn_zsj", ["nz_id_globalni"], :name => "nz_id_globalni"

FactoryBot.define do

  factory :TypZsj, class: Typ::Zsj do

  end

end