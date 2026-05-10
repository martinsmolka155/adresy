#encoding: utf-8
#create_table "rn_zpusob_ochrany_pozemku", :id => false, :force => true do |t|
#  t.integer "zpusob_ochrany_kod",              :default => 0, :null => false
#  t.integer "parcela_id",         :limit => 8, :default => 0, :null => false
#  t.integer "id_trans_ruian",     :limit => 8
#  t.integer "rizeni_id",          :limit => 8
#end
#
#add_index "rn_zpusob_ochrany_pozemku", ["id_trans_ruian"], :name => "id_trans_ruian"
#add_index "rn_zpusob_ochrany_pozemku", ["parcela_id"], :name => "parcela_id"
#add_index "rn_zpusob_ochrany_pozemku", ["rizeni_id"], :name => "rizeni_id"

require "spec_helper"

describe 'Základní vlastnosti' do
  before :each do

  end

  it "by mělo zpracovat položku a přiřadit obec" do
    zop_data = { :parcela_id => 2, :rizeni_id => 6 }
    zop = Typ::ZpusobOchranyPozemku.vytvor_objekt(zop_data)
    zop.rizeni_id.should == 6

    zpusob_ochrany_kod_h = 140
    zop.zpusob_ochrany_kod.should == 0
    zop.kod = zpusob_ochrany_kod_h
    zop.zpusob_ochrany_kod.should == 140

    zop.inserts.count.should == 1
    zop.deletes.count.should == 0
  end
end