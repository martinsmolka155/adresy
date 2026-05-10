#encoding: utf-8
#create_table "rn_bonit_dily_parcel", :id => false, :force => true do |t|
#  t.integer "parcela_id",     :limit => 8, :default => 0, :null => false
#  t.integer "bpej_kod",                    :default => 0, :null => false
#  t.integer "vymera"
#  t.integer "id_trans_ruian", :limit => 8
#  t.integer "rizeni_id",      :limit => 8
#end
#
#add_index "rn_bonit_dily_parcel", ["id_trans_ruian"], :name => "id_trans_ruian"

require "spec_helper"

describe 'Základní vlastnosti' do
  before :each do

  end

  it "by mělo zpracovat položku a přiřadit obec" do
    bdp_data = { :parcela_id => 2, :vymera => 5 }
    bdp = Typ::BonitDilyParcel.vytvor_objekt(bdp_data)
    bdp.vymera.should == 5

    bpej_kod_h = 130
    bdp.bpej_kod.should == 0
    bdp.bonitovana_jednotka_kod = bpej_kod_h
    bdp.bpej_kod.should == 130

    bdp.inserts.count.should == 1
    bdp.deletes.count.should == 0
  end
end