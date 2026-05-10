#encoding: utf-8
#create_table "rn_detailni_tea", :id => false, :force => true do |t|
#  t.integer "kod"
#  t.integer "stavobj_kod"
#  t.boolean "nespravny"
#  t.integer "pocet_bytu"
#  t.integer "pocet_podlazi"
#  t.integer "druh_konstrukce_kod"
#  t.integer "pripoj_kanal_sit_kod"
#  t.integer "pripoj_plyn_kod"
#  t.integer "pripoj_vodovod_kod"
#  t.boolean "pripoj_el_energie"
#  t.integer "zpusob_vytapeni_kod"
#  t.integer "id_trans_ruian",       :limit => 8
#  t.date    "plati_od"
#  t.integer "nz_id_globalni",       :limit => 8
#end
#
#add_index "rn_detailni_tea", ["druh_konstrukce_kod"], :name => "druh_konstrukce_kod"
#add_index "rn_detailni_tea", ["id_trans_ruian"], :name => "id_trans_ruian"
#add_index "rn_detailni_tea", ["nz_id_globalni"], :name => "nz_id_globalni"
#add_index "rn_detailni_tea", ["pripoj_kanal_sit_kod"], :name => "pripoj_kanal_sit_kod"
#add_index "rn_detailni_tea", ["pripoj_plyn_kod"], :name => "pripoj_plyn_kod"
#add_index "rn_detailni_tea", ["pripoj_vodovod_kod"], :name => "pripoj_vodovod_kod"
#add_index "rn_detailni_tea", ["stavobj_kod"], :name => "stavobj_kod"
#add_index "rn_detailni_tea", ["zpusob_vytapeni_kod"], :name => "zpusob_vytapeni_kod"

require "spec_helper"

describe 'Základní vlastnosti' do
  before :each do

  end

  it "by mělo zpracovat položku a přiřadit vlastnosti" do
    dt_data = { :kod => 2, :pocet_bytu => 10, :plati_od => 1.week.ago.to_date }
    dt = Typ::DetailniTea.vytvor_objekt(dt_data)
    dt.pocet_bytu.should == 10
    dt.plati_od.should == 1.week.ago.to_date

    kanalizace_h = 150
    dt.pripoj_kanal_sit_kod.should be_nil
    dt.pripojeni_kanalizace_kod = kanalizace_h
    dt.pripoj_kanal_sit_kod.should == 150

    plyn_h = 151
    dt.pripoj_plyn_kod.should be_nil
    dt.pripojeni_plyn_kod = plyn_h
    dt.pripoj_plyn_kod.should == 151

    voda_h = 152
    dt.pripoj_vodovod_kod.should be_nil
    dt.pripojeni_vodovod_kod = voda_h
    dt.pripoj_vodovod_kod.should == 152

    dt.inserts.count.should == 1
    dt.deletes.count.should == 0

    amk1 = { :kod => 3 }
    dt.adresni_misto_kod = amk1
    dt.inserts.count.should == 2
    dt.deletes.count.should == 0

    amk2 = { :kod => [4,5,6] }
    dt.adresni_misto_kod = amk2
    dt.inserts.count.should == 5
    dt.deletes.count.should == 0
  end
end