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

require "spec_helper"

describe 'Základní vlastnosti' do
  before :each do

  end

  it "by mělo zpracovat položku a přiřadit katastrální území" do
    zsj_data = { :kod => 2, :nazev => 'nazev_zsj', :plati_od => 1.week.ago.to_date }
    zsj = Typ::Zsj.vytvor_objekt(zsj_data)
    zsj.nazev.should == 'nazev_zsj'
    zsj.plati_od.should == 1.week.ago.to_date

    ku_h = { :kod => 110 }
    zsj.katuz_kod.should be_nil
    zsj.katastralni_uzemi = ku_h
    zsj.katuz_kod.should == 110

    zsj.inserts.count.should == 1
    zsj.deletes.count.should == 0
  end
end