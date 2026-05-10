#encoding: utf-8
# == Schema Information
#
# Table name: rn_adresni_misto
#
#  kod                      :integer          default(0), not null, primary key
#  nespravny                :boolean
#  adrp_psc                 :integer
#  ulice_kod                :integer
#  stavobj_kod              :integer
#  cislo_domovni            :integer
#  cislo_orientacni_hodnota :integer
#  cislo_orientacni_pismeno :string(1)
#  id_trans_ruian           :integer
#  plati_od                 :date
#  zmena_grafiky            :boolean
#  nz_id_globalni           :integer
#  definicni_bod_x          :integer
#  definicni_bod_y          :integer
#  vo_kod                   :integer
#

#create_table "rn_adresni_misto", :id => false, :force => true do |t|
#  t.integer "kod"
#  t.boolean "nespravny"
#  t.integer "adrp_psc"
#  t.integer "ulice_kod"
#  t.integer "stavobj_kod"
#  t.integer "cislo_domovni"
#  t.integer "cislo_orientacni_hodnota"
#  t.string  "cislo_orientacni_pismeno", :limit => 1
#  t.integer "id_trans_ruian",           :limit => 8
#  t.date    "plati_od"
#  t.boolean "zmena_grafiky"
#  t.integer "nz_id_globalni",           :limit => 8
#  t.integer "definicni_bod_x"
#  t.integer "definicni_bod_y"
#end
#
#add_index "rn_adresni_misto", ["adrp_psc"], :name => "adrp_psc"
#add_index "rn_adresni_misto", ["id_trans_ruian"], :name => "id_trans_ruian"
#add_index "rn_adresni_misto", ["nz_id_globalni"], :name => "nz_id_globalni"
#add_index "rn_adresni_misto", ["stavobj_kod"], :name => "stavobj_kod"
#add_index "rn_adresni_misto", ["ulice_kod"], :name => "ulice_kod"

require "spec_helper"

describe 'Základní vlastnosti' do
  before :each do

  end

  it "by mělo zpracovat položku a přiřadit stát" do
    am_data = { :kod => 2, :cislo_orientacni_pismeno => 'cislo_orientacni_pismeno_am', :plati_od => 1.week.ago.to_date }
    am = Typ::AdresniMisto.vytvor_objekt(am_data)
    am.cislo_orientacni_pismeno.should == 'cislo_orientacni_pismeno_am'
    am.plati_od.should == 1.week.ago.to_date

    psc_h = 70
    am.adrp_psc.should be_nil
    am.psc = psc_h
    am.adrp_psc.should == 70

    so_h = { :kod => 71 }
    am.stavobj_kod.should be_nil
    am.stavebni_objekt = so_h
    am.stavobj_kod.should == 71

    ulice_h = { :kod => 72 }
    am.ulice_kod.should be_nil
    am.ulice = ulice_h
    am.ulice_kod.should == 72

    cislo_orientacni_h = 73
    am.cislo_orientacni_hodnota.should be_nil
    am.cislo_orientacni = cislo_orientacni_h
    am.cislo_orientacni_hodnota.should == 73

    geometrie_h = {:definicni_bod => {:adresni_bod => { :point => { :pos => '75 74' }}}}
    am.definicni_bod_x.should be_nil
    am.definicni_bod_y.should be_nil
    am.geometrie = geometrie_h
    am.definicni_bod_x.should == 74
    am.definicni_bod_y.should == 75
    am.inserts.count.should == 1
    am.deletes.count.should == 0
  end
end
