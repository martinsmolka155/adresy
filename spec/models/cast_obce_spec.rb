#encoding: utf-8
# == Schema Information
#
# Table name: rn_cast_obce
#
#  kod             :integer          default(0), not null, primary key
#  nazev           :string(48)
#  nespravny       :boolean
#  obec_kod        :integer
#  mluv_char_pad_2 :string(48)
#  mluv_char_pad_3 :string(48)
#  mluv_char_pad_4 :string(48)
#  mluv_char_pad_5 :string(48)
#  mluv_char_pad_6 :string(48)
#  mluv_char_pad_7 :string(48)
#  id_trans_ruian  :integer
#  zmena_grafiky   :boolean
#  plati_od        :date
#  nz_id_globalni  :integer
#  definicni_bod_x :integer
#  definicni_bod_y :integer
#  datum_vzniku    :date
#

#create_table "rn_cast_obce", :id => false, :force => true do |t|
#  t.integer "kod"
#  t.string  "nazev",           :limit => 48
#  t.boolean "nespravny"
#  t.integer "obec_kod"
#  t.string  "mluv_char_pad_2", :limit => 48
#  t.string  "mluv_char_pad_3", :limit => 48
#  t.string  "mluv_char_pad_4", :limit => 48
#  t.string  "mluv_char_pad_5", :limit => 48
#  t.string  "mluv_char_pad_6", :limit => 48
#  t.string  "mluv_char_pad_7", :limit => 48
#  t.integer "id_trans_ruian",  :limit => 8
#  t.boolean "zmena_grafiky"
#  t.date    "plati_od"
#  t.integer "nz_id_globalni",  :limit => 8
#  t.integer "definicni_bod_x"
#  t.integer "definicni_bod_y"
#end
#
#add_index "rn_cast_obce", ["id_trans_ruian"], :name => "id_trans_ruian"
#add_index "rn_cast_obce", ["nz_id_globalni"], :name => "nz_id_globalni"
#add_index "rn_cast_obce", ["obec_kod"], :name => "obec_kod"

require "spec_helper"

describe 'Základní vlastnosti' do
  before :each do

  end

  it "by mělo zpracovat položku a přiřadit stát" do
    co_data = { :kod => 2, :nazev => 'nazev_co', :plati_od => 1.week.ago.to_date }
    co = Typ::CastObce.vytvor_objekt(co_data)
    co.nazev.should == 'nazev_co'
    co.plati_od.should == 1.week.ago.to_date

    obec_h = { :kod => 80 }
    co.obec_kod.should be_nil
    co.obec = obec_h
    co.obec_kod.should == 80
    co.inserts.count.should == 1
    co.deletes.count.should == 0
  end
end
