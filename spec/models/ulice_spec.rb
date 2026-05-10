#encoding: utf-8
# == Schema Information
#
# Table name: rn_ulice
#
#  kod            :integer          default(0), not null, primary key
#  nazev          :string(48)
#  nespravny      :boolean
#  obec_kod       :integer
#  id_trans_ruian :integer
#  plati_od       :date
#  nz_id_globalni :integer
#  zmena_grafiky  :boolean
#

#create_table "rn_ulice", :id => false, :force => true do |t|
#  t.integer "kod"
#  t.string  "nazev",          :limit => 48
#  t.boolean "nespravny"
#  t.integer "obec_kod"
#  t.integer "id_trans_ruian", :limit => 8
#  t.date    "plati_od"
#  t.integer "nz_id_globalni", :limit => 8
#  t.boolean "zmena_grafiky"
#end
#
#add_index "rn_ulice", ["id_trans_ruian"], :name => "id_trans_ruian"
#add_index "rn_ulice", ["nz_id_globalni"], :name => "nz_id_globalni"
#add_index "rn_ulice", ["obec_kod"], :name => "obec_kod"

require "spec_helper"

describe 'Základní vlastnosti' do
  before :each do

  end

  it "by mělo zpracovat položku a přiřadit stát" do
    ulice_data = { :kod => 2, :nazev => 'nazev_ulice', :plati_od => 1.week.ago.to_date }
    ulice = Typ::Ulice.vytvor_objekt(ulice_data)
    ulice.nazev.should == 'nazev_ulice'
    ulice.plati_od.should == 1.week.ago.to_date

    obec_h = { :kod => 80 }
    ulice.obec_kod.should be_nil
    ulice.obec = obec_h
    ulice.obec_kod.should == 80

    ulice.inserts.count.should == 1
    ulice.deletes.count.should == 0
  end
end
