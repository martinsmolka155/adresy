#encoding: utf-8
#create_table "rn_zpusob_ochrany_objektu", :id => false, :force => true do |t|
#  t.integer "stavobj_kod",                     :default => 0, :null => false
#  t.integer "zpusob_ochrany_kod",              :default => 0, :null => false
#  t.integer "id_trans_ruian",     :limit => 8
#  t.integer "rizeni_id",          :limit => 8
#end
#
#add_index "rn_zpusob_ochrany_objektu", ["id_trans_ruian"], :name => "id_trans_ruian"

require "spec_helper"

describe 'Základní vlastnosti' do
  before :each do

  end

  it "by mělo zpracovat položku a přiřadit obec" do
    zoo_data = { :stavobj_kod => 2, :rizeni_id => 6 }
    zoo = Typ::ZpusobOchranyObjektu.vytvor_objekt(zoo_data)
    zoo.rizeni_id.should == 6

    zpusob_ochrany_kod_h = 150
    zoo.zpusob_ochrany_kod.should == 0
    zoo.kod = zpusob_ochrany_kod_h
    zoo.zpusob_ochrany_kod.should == 150

    zoo.inserts.count.should == 1
    zoo.deletes.count.should == 0
  end
end