#encoding: utf-8
#create_table "rn_orp", :id => false, :force => true do |t|
#  t.integer "kod"
#  t.string  "nazev",            :limit => 48
#  t.boolean "nespravny"
#  t.integer "vusc_kod"
#  t.integer "spravni_obec_kod"
#  t.integer "id_trans_ruian",   :limit => 8
#  t.date    "plati_od"
#  t.integer "nz_id_globalni",   :limit => 8
#  t.boolean "zmena_grafiky"
#  t.integer "definicni_bod_x"
#  t.integer "definicni_bod_y"
#end
#
#add_index "rn_orp", ["id_trans_ruian"], :name => "id_trans_ruian"
#add_index "rn_orp", ["nz_id_globalni"], :name => "nz_id_globalni"
#add_index "rn_orp", ["spravni_obec_kod"], :name => "spravni_obec_kod"
#add_index "rn_orp", ["vusc_kod"], :name => "vusc_kod"

require "spec_helper"

describe 'Základní vlastnosti' do
  before :each do

  end

  it "by mělo zpracovat položku a přiřadit stát" do
    orp_data = { :kod => 2, :nazev => 'nazev_orp', :plati_od => 1.week.ago.to_date }
    orp = Typ::Orp.vytvor_objekt(orp_data)
    orp.nazev.should == 'nazev_orp'
    orp.plati_od.should == 1.week.ago.to_date

    vucs_h = { :kod => 50 }
    orp.vusc_kod.should be_nil
    orp.vusc = vucs_h
    orp.vusc_kod.should == 50

    orp.inserts.count.should == 1
    orp.deletes.count.should == 0
  end
end