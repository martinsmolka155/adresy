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

require "spec_helper"

describe 'Základní vlastnosti' do
  before :each do

  end

  it "by mělo zpracovat položku a přiřadit stát" do
    rs_data = { :kod => 2, :nazev => 'nazev_kraj', :plati_od => 1.week.ago.to_date }
    rs = Typ::RegionSoudrznosti.vytvor_objekt(rs_data)
    rs.nazev.should == 'nazev_kraj'
    rs.plati_od.should == 1.week.ago.to_date

    stat_h = { :kod => 30 }
    rs.stat_kod.should be_nil
    rs.stat = stat_h
    rs.stat_kod.should == 30

    rs.inserts.count.should == 1
    rs.deletes.count.should == 0
  end
end