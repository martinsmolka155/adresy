#encoding: utf-8
#create_table "rn_mop", :id => false, :force => true do |t|
#  t.integer "kod"
#  t.string  "nazev",           :limit => 32
#  t.boolean "nespravny"
#  t.integer "obec_kod"
#  t.integer "id_trans_ruian",  :limit => 8
#  t.date    "plati_od"
#  t.integer "nz_id_globalni",  :limit => 8
#  t.boolean "zmena_grafiky"
#  t.integer "definicni_bod_x"
#  t.integer "definicni_bod_y"
#end
#
#add_index "rn_mop", ["id_trans_ruian"], :name => "id_trans_ruian"
#add_index "rn_mop", ["nz_id_globalni"], :name => "nz_id_globalni"
#add_index "rn_mop", ["obec_kod"], :name => "obec_kod"

require "spec_helper"

describe 'Základní vlastnosti' do
  before :each do

  end

  it "by mělo zpracovat položku a přiřadit obec" do
    mop_data = { :kod => 2, :nazev => 'nazev_mop', :plati_od => 1.week.ago.to_date }
    mop = Typ::Mop.vytvor_objekt(mop_data)
    mop.nazev.should == 'nazev_mop'
    mop.plati_od.should == 1.week.ago.to_date

    obec_h = { :kod => 90 }
    mop.obec_kod.should be_nil
    mop.obec = obec_h
    mop.obec_kod.should == 90

    mop.inserts.count.should == 1
    mop.deletes.count.should == 0
  end
end