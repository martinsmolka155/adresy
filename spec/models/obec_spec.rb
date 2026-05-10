#encoding: utf-8
# == Schema Information
#
# Table name: rn_obec
#
#  kod                   :integer          default(0), not null, primary key
#  nazev                 :string(48)
#  nespravny             :boolean
#  okres_kod             :integer
#  pou_kod               :integer
#  mluv_char_pad_2       :string(48)
#  mluv_char_pad_3       :string(48)
#  mluv_char_pad_4       :string(48)
#  mluv_char_pad_5       :string(48)
#  mluv_char_pad_6       :string(48)
#  mluv_char_pad_7       :string(48)
#  zmena_grafiky         :boolean
#  cleneni_sm_rozsah_kod :integer
#  cleneni_sm_typ_kod    :integer
#  status_kod            :integer
#  vlajka_text           :string(4000)
#  vlajka_obrazek        :binary(65535)
#  znak_text             :string(4000)
#  znak_obrazek          :binary(65535)
#  id_trans_ruian        :integer
#  plati_od              :date
#  nz_id_globalni        :integer
#  definicni_bod_x       :integer
#  definicni_bod_y       :integer
#  datum_vzniku          :date
#

#create_table "rn_obec", :id => false, :force => true do |t|
#  t.integer "kod"
#  t.string  "nazev",                 :limit => 48
#  t.boolean "nespravny"
#  t.integer "okres_kod"
#  t.integer "pou_kod"
#  t.string  "mluv_char_pad_2",       :limit => 48
#  t.string  "mluv_char_pad_3",       :limit => 48
#  t.string  "mluv_char_pad_4",       :limit => 48
#  t.string  "mluv_char_pad_5",       :limit => 48
#  t.string  "mluv_char_pad_6",       :limit => 48
#  t.string  "mluv_char_pad_7",       :limit => 48
#  t.boolean "zmena_grafiky"
#  t.integer "cleneni_sm_rozsah_kod"
#  t.integer "cleneni_sm_typ_kod"
#  t.integer "status_kod"
#  t.string  "vlajka_text",           :limit => 4000
#  t.binary  "vlajka_obrazek"
#  t.string  "znak_text",             :limit => 4000
#  t.binary  "znak_obrazek"
#  t.integer "id_trans_ruian",        :limit => 8
#  t.date    "plati_od"
#  t.integer "nz_id_globalni",        :limit => 8
#  t.integer "definicni_bod_x"
#  t.integer "definicni_bod_y"
#end
#
#add_index "rn_obec", ["cleneni_sm_rozsah_kod"], :name => "cleneni_sm_rozsah_kod"
#add_index "rn_obec", ["cleneni_sm_typ_kod"], :name => "cleneni_sm_typ_kod"
#add_index "rn_obec", ["id_trans_ruian"], :name => "id_trans_ruian"
#add_index "rn_obec", ["nz_id_globalni"], :name => "nz_id_globalni"
#add_index "rn_obec", ["okres_kod"], :name => "okres_kod"
#add_index "rn_obec", ["pou_kod"], :name => "pou_kod"
#add_index "rn_obec", ["status_kod"], :name => "status_kod"

require "spec_helper"

describe 'Základní vlastnosti' do
  before :each do

  end

  it "by mělo zpracovat položku a přiřadit stát" do
    obec_data = { :kod => 2, :nazev => 'nazev_obec', :plati_od => 1.week.ago.to_date }
    obec = Typ::Obec.vytvor_objekt(obec_data)
    obec.nazev.should == 'nazev_obec'
    obec.plati_od.should == 1.week.ago.to_date

    okres_h = { :kod => 60 }
    obec.okres_kod.should be_nil
    obec.okres = okres_h
    obec.okres_kod.should == 60

    pou_h = { :kod => 61 }
    obec.pou_kod.should be_nil
    obec.pou = pou_h
    obec.pou_kod.should == 61

    obec.inserts.count.should == 1
    obec.deletes.count.should == 0
  end
end
