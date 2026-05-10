#encoding: utf-8
# == Schema Information
#
# Table name: rn_vusc
#
#  kod             :integer          default(0), not null, primary key
#  nazev           :string(32)
#  nespravny       :boolean
#  regsoudr_kod    :integer
#  id_trans_ruian  :integer
#  nuts_lau        :string(6)
#  plati_od        :date
#  nz_id_globalni  :integer
#  zmena_grafiky   :boolean
#  definicni_bod_x :integer
#  definicni_bod_y :integer
#  datum_vzniku    :date
#

#create_table "rn_vusc", :id => false, :force => true do |t|
#  t.integer "kod"
#  t.string  "nazev",           :limit => 32
#  t.boolean "nespravny"
#  t.integer "regsoudr_kod"
#  t.integer "id_trans_ruian",  :limit => 8
#  t.string  "nuts_lau",        :limit => 6
#  t.date    "plati_od"
#  t.integer "nz_id_globalni",  :limit => 8
#  t.boolean "zmena_grafiky"
#  t.integer "definicni_bod_x"
#  t.integer "definicni_bod_y"
#end
#
#add_index "rn_vusc", ["id_trans_ruian"], :name => "id_trans_ruian"
#add_index "rn_vusc", ["nz_id_globalni"], :name => "nz_id_globalni"
#add_index "rn_vusc", ["regsoudr_kod"], :name => "regsoudr_kod"

require "spec_helper"

describe 'Základní vlastnosti' do
  before :each do

  end

  it "by mělo zpracovat položku a přiřadit stát" do
    vusc_data = { :kod => 2, :nazev => 'nazev_vusc', :plati_od => 1.week.ago.to_date }
    vusc = Typ::Vusc.vytvor_objekt(vusc_data)
    vusc.nazev.should == 'nazev_vusc'
    vusc.plati_od.should == 1.week.ago.to_date

    rs_h = { :kod => 40 }
    vusc.regsoudr_kod.should be_nil
    vusc.region_soudrznosti = rs_h
    vusc.regsoudr_kod.should == 40

    vusc.inserts.count.should == 1
    vusc.deletes.count.should == 0
  end
end
