#encoding: utf-8
# == Schema Information
#
# Table name: rn_katastralni_uzemi
#
#  kod             :integer          default(0), not null, primary key
#  nazev           :string(48)
#  nespravny       :boolean
#  obec_kod        :integer
#  ma_dkm          :boolean
#  mluv_char_pad_2 :string(48)
#  mluv_char_pad_3 :string(48)
#  mluv_char_pad_4 :string(48)
#  mluv_char_pad_5 :string(48)
#  mluv_char_pad_6 :string(48)
#  mluv_char_pad_7 :string(48)
#  rizeni_id       :integer
#  plati_od        :date
#  nz_id_globalni  :integer
#  id_trans_ruian  :integer
#  definicni_bod_x :integer
#  definicni_bod_y :integer
#  datum_vzniku    :date
#

#create_table "rn_katastralni_uzemi", :id => false, :force => true do |t|
#  t.integer "kod"
#  t.string  "nazev",           :limit => 48
#  t.boolean "nespravny"
#  t.integer "obec_kod"
#  t.boolean "ma_dkm"
#  t.string  "mluv_char_pad_2", :limit => 48
#  t.string  "mluv_char_pad_3", :limit => 48
#  t.string  "mluv_char_pad_4", :limit => 48
#  t.string  "mluv_char_pad_5", :limit => 48
#  t.string  "mluv_char_pad_6", :limit => 48
#  t.string  "mluv_char_pad_7", :limit => 48
#  t.integer "rizeni_id",       :limit => 8
#  t.date    "plati_od"
#  t.integer "nz_id_globalni",  :limit => 8
#  t.integer "id_trans_ruian",  :limit => 8
#  t.integer "definicni_bod_x"
#  t.integer "definicni_bod_y"
#end
#
#add_index "rn_katastralni_uzemi", ["id_trans_ruian"], :name => "id_trans_ruian"
#add_index "rn_katastralni_uzemi", ["nz_id_globalni"], :name => "nz_id_globalni"
#add_index "rn_katastralni_uzemi", ["obec_kod"], :name => "obec_kod"

require "spec_helper"

describe 'Základní vlastnosti' do
  before :each do

  end

  it "by mělo zpracovat položku a přiřadit obec" do
    ks_data = { :kod => 2, :nazev => 'nazev_ks', :plati_od => 1.week.ago.to_date }
    ks = Typ::KatastralniUzemi.vytvor_objekt(ks_data)
    ks.nazev.should == 'nazev_ks'
    ks.plati_od.should == 1.week.ago.to_date

    obec_h = { :kod => 120 }
    ks.obec_kod.should be_nil
    ks.obec = obec_h
    ks.obec_kod.should == 120

    dkm_h = "A"
    expect(ks.ma_dkm).to be_falsey
    ks.existuje_digitalni_mapa = dkm_h
    expect(ks.ma_dkm).to be_truthy

    ks.inserts.count.should == 1
    ks.deletes.count.should == 0
  end
end
