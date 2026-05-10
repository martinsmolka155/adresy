#encoding: utf-8
#create_table "rn_stat", :id => false, :force => true do |t|
#  t.integer "kod"
#  t.string  "nazev",           :limit => 32
#  t.boolean "nespravny"
#  t.integer "id_trans_ruian",  :limit => 8
#  t.string  "nuts_lau",        :limit => 6
#  t.date    "plati_od"
#  t.integer "nz_id_globalni",  :limit => 8
#  t.boolean "zmena_grafiky"
#  t.integer "definicni_bod_x"
#  t.integer "definicni_bod_y"
#end
#
#add_index "rn_stat", ["id_trans_ruian"], :name => "id_trans_ruian"
#add_index "rn_stat", ["nz_id_globalni"], :name => "nz_id_globalni"

require "spec_helper"

describe 'Základní vlastnosti' do
  before :each do
    #@stat = build(Typ::Stat)
  end

  it "by mělo zpracovat položku" do
    stat_data = { :kod => 1, :nuts_lau => 'nuts_lau_st', :plati_od => 1.week.ago.to_date }
    stat = Typ::Stat.vytvor_objekt(stat_data)
    stat.kod.should == 1
    stat.nuts_lau.should == 'nuts_lau_st'
    stat.plati_od.should == 1.week.ago.to_date

    stat.inserts.count.should == 1
    stat.deletes.count.should == 0
  end
end