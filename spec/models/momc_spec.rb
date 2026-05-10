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

require "spec_helper"

describe 'Základní vlastnosti' do
  before :each do

  end

  it "by mělo zpracovat položku a přiřadit obec" do
    momc_data = { :kod => 2, :nazev => 'nazev_momc', :plati_od => 1.week.ago.to_date }
    momc = Typ::Momc.vytvor_objekt(momc_data)
    momc.nazev.should == 'nazev_momc'
    momc.plati_od.should == 1.week.ago.to_date

    obec_h = { :kod => 100 }
    momc.obec_kod.should be_nil
    momc.obec = obec_h
    momc.obec_kod.should == 100

    mop_h = { :kod => 101 }
    momc.mop_kod.should be_nil
    momc.mop = mop_h
    momc.mop_kod.should == 101

    so_h = { :kod => 101 }
    momc.spravobv_kod.should be_nil
    momc.spravni_obvod = so_h
    momc.spravobv_kod.should == 101

    momc.inserts.count.should == 1
    momc.deletes.count.should == 0
  end
end