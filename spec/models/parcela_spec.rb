#encoding: utf-8
# == Schema Information
#
# Table name: rn_parcela
#
#  id                 :integer          default(0), not null, primary key
#  nespravny          :boolean
#  katuz_kod          :integer
#  druh_pozemku_kod   :integer
#  druh_cislovani_kod :integer
#  kmenove_cislo      :integer
#  poddeleni_cisla    :integer
#  vymera_parcely     :integer
#  id_trans_ruian     :integer
#  zpusob_vyu_poz_kod :integer
#  rizeni_id          :integer
#  plati_od           :date
#  definicni_bod_x    :integer
#  definicni_bod_y    :integer
#

#create_table "rn_parcela", :id => false, :force => true do |t|
#  t.integer "id",                 :limit => 8
#  t.boolean "nespravny"
#  t.integer "katuz_kod"
#  t.integer "druh_pozemku_kod"
#  t.integer "druh_cislovani_kod"
#  t.integer "kmenove_cislo"
#  t.integer "poddeleni_cisla"
#  t.integer "vymera_parcely",     :limit => 8
#  t.integer "id_trans_ruian",     :limit => 8
#  t.integer "zpusob_vyu_poz_kod"
#  t.integer "rizeni_id",          :limit => 8
#  t.date    "plati_od"
#  t.integer "definicni_bod_x"
#  t.integer "definicni_bod_y"
#end
#
#add_index "rn_parcela", ["druh_cislovani_kod"], :name => "druh_cislovani_kod"
#add_index "rn_parcela", ["druh_pozemku_kod"], :name => "druh_pozemku_kod"
#add_index "rn_parcela", ["id_trans_ruian"], :name => "id_trans_ruian"
#add_index "rn_parcela", ["katuz_kod"], :name => "katuz_kod"
#add_index "rn_parcela", ["zpusob_vyu_poz_kod"], :name => "zpusob_vyu_poz_kod"

require "spec_helper"

describe 'Základní vlastnosti' do
  before :each do

  end

  it "by mělo zpracovat položku a přiřadit vlastnosti" do
    parcela_data = { :id => 2, :vymera_parcely => 10, :plati_od => 1.week.ago.to_date }
    parcela = Typ::Parcela.vytvor_objekt(parcela_data)
    parcela.inserts.count.should == 1
    parcela.deletes.count.should == 2
    parcela.vymera_parcely.should == 10
    parcela.plati_od.should == 1.week.ago.to_date

    ku_h = { :kod => 160 }
    parcela.katuz_kod.should be_nil
    parcela.katastralni_uzemi = ku_h
    parcela.katuz_kod.should == 160

    zvp_h = 161
    parcela.zpusob_vyu_poz_kod.should be_nil
    parcela.zpusoby_vyuziti_pozemku = zvp_h
    parcela.zpusob_vyu_poz_kod.should == 161

    poc_h = 162
    parcela.poddeleni_cisla.should be_nil
    parcela.pododdeleni_cisla = poc_h
    parcela.poddeleni_cisla.should == 162

    bdp1 = { :bonitovany_dil => { :bonitovana_jednotka_kod => 163, :vymera => 164 }}
    parcela.bonitovane_dily = bdp1
    parcela.inserts.count.should == 2
    parcela.deletes.count.should == 2

    bdp2 = { :bonitovany_dil => [{ :bonitovana_jednotka_kod => 163, :vymera => 164 },{ :bonitovana_jednotka_kod => 165, :vymera => 166 }]}
    parcela.bonitovane_dily = bdp2
    parcela.inserts.count.should == 4
    parcela.deletes.count.should == 2

    zop1 = { :zpusob_ochrany => { :kod => 167 }}
    parcela.zpusoby_ochrany_pozemku = zop1
    parcela.inserts.count.should == 5
    parcela.deletes.count.should == 2

    zop2 = { :zpusob_ochrany => [{ :kod => 169 },{ :kod => 170 }]}
    parcela.zpusoby_ochrany_pozemku = zop2
    parcela.inserts.count.should == 7
    parcela.deletes.count.should == 2
  end
end
