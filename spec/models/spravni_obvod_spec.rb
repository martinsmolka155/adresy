#encoding: utf-8
#create_table "rn_spravni_obvod", :id => false, :force => true do |t|
#  t.integer "kod"
#  t.string  "nazev",            :limit => 32
#  t.boolean "nespravny"
#  t.integer "obec_kod"
#  t.integer "spravni_momc_kod"
#  t.integer "id_trans_ruian",   :limit => 8
#  t.date    "plati_od"
#  t.integer "nz_id_globalni",   :limit => 8
#  t.boolean "zmena_grafiky"
#  t.integer "definicni_bod_x"
#  t.integer "definicni_bod_y"
#end
#
#add_index "rn_spravni_obvod", ["id_trans_ruian"], :name => "id_trans_ruian"
#add_index "rn_spravni_obvod", ["nz_id_globalni"], :name => "nz_id_globalni"
#add_index "rn_spravni_obvod", ["obec_kod"], :name => "obec_kod"
#add_index "rn_spravni_obvod", ["spravni_momc_kod"], :name => "spravni_momc_kod"

require "spec_helper"

describe 'Základní vlastnosti' do
  before :each do

  end

  it "by mělo zpracovat položku a přiřadit stát" do
    so_data = { :kod => 2, :nazev => 'nazev_so', :plati_od => 1.week.ago.to_date }
    so = Typ::SpravniObvod.vytvor_objekt(so_data)
    so.nazev.should == 'nazev_so'
    so.plati_od.should == 1.week.ago.to_date

    obec_h = { :kod => 80 }
    so.obec_kod.should be_nil
    so.obec = obec_h
    so.obec_kod.should == 80

    so.inserts.count.should == 1
    so.deletes.count.should == 0
  end
end