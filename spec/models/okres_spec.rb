#encoding: utf-8
# == Schema Information
#
# Table name: rn_okres
#
#  kod             :integer          default(0), not null, primary key
#  nazev           :string(32)
#  nespravny       :boolean
#  vusc_kod        :integer
#  kraj_kod        :integer
#  id_trans_ruian  :integer
#  nuts_lau        :string(6)
#  plati_od        :date
#  nz_id_globalni  :integer
#  zmena_grafiky   :boolean
#  definicni_bod_x :integer
#  definicni_bod_y :integer
#  datum_vzniku    :date
#

#create_table "rn_okres", :id => false, :force => true do |t|
#  t.integer "kod"
#  t.string  "nazev",           :limit => 32
#  t.boolean "nespravny"
#  t.integer "vusc_kod"
#  t.integer "kraj_kod"
#  t.integer "id_trans_ruian",  :limit => 8
#  t.string  "nuts_lau",        :limit => 6
#  t.date    "plati_od"
#  t.integer "nz_id_globalni",  :limit => 8
#  t.boolean "zmena_grafiky"
#  t.integer "definicni_bod_x"
#  t.integer "definicni_bod_y"
#end
#
#add_index "rn_okres", ["id_trans_ruian"], :name => "id_trans_ruian"
#add_index "rn_okres", ["kraj_kod"], :name => "kraj_kod"
#add_index "rn_okres", ["nz_id_globalni"], :name => "nz_id_globalni"
#add_index "rn_okres", ["vusc_kod"], :name => "vusc_kod"

require "spec_helper"

describe 'Základní vlastnosti' do
  before :each do

  end

  it "by mělo zpracovat položku a přiřadit stát" do
    okres_data = { :kod => 2, :nazev => 'nazev_okres', :plati_od => 1.week.ago.to_date }
    okres = Typ::Okres.vytvor_objekt(okres_data)
    okres.nazev.should == 'nazev_okres'
    okres.plati_od.should == 1.week.ago.to_date

    kraj_h = { :kod => 20 }
    okres.kraj_kod.should be_nil
    okres.kraj = kraj_h
    okres.kraj_kod.should == 20

    vusc_h = { :kod => 21 }
    okres.vusc_kod.should be_nil
    okres.vusc = vusc_h
    okres.vusc_kod.should == 21

    okres.inserts.count.should == 1
    okres.deletes.count.should == 0
  end
end
