#encoding: utf-8
# == Schema Information
#
# Table name: rn_kraj
#
#  kod             :integer          default(0), not null, primary key
#  nazev           :string(32)
#  nespravny       :boolean
#  stat_kod        :integer
#  id_trans_ruian  :integer
#  plati_od        :date
#  nz_id_globalni  :integer
#  zmena_grafiky   :boolean
#  definicni_bod_x :integer
#  definicni_bod_y :integer
#  datum_vzniku    :date
#

#create_table "rn_kraj", :id => false, :force => true do |t|
#  t.integer "kod"
#  t.string  "nazev",           :limit => 32
#  t.boolean "nespravny"
#  t.integer "stat_kod"
#  t.integer "id_trans_ruian",  :limit => 8
#  t.date    "plati_od"
#  t.integer "nz_id_globalni",  :limit => 8
#  t.boolean "zmena_grafiky"
#  t.integer "definicni_bod_x"
#  t.integer "definicni_bod_y"
#end
#
#add_index "rn_kraj", ["id_trans_ruian"], :name => "id_trans_ruian"
#add_index "rn_kraj", ["nz_id_globalni"], :name => "nz_id_globalni"
#add_index "rn_kraj", ["stat_kod"], :name => "stat_kod"

require "spec_helper"

describe 'Základní vlastnosti' do
  before :each do

  end

  it "by mělo zpracovat položku a přiřadit stát" do
    kraj_data = { :kod => 2, :nazev => 'nazev_kraj', :plati_od => 1.week.ago.to_date }
    kraj = Typ::Kraj.vytvor_objekt(kraj_data)
    kraj.nazev.should == 'nazev_kraj'
    kraj.plati_od.should == 1.week.ago.to_date

    stat_h = { :kod => 10 }
    kraj.stat_kod.should be_nil
    kraj.stat = stat_h
    kraj.stat_kod.should == 10

    kraj.inserts.count.should == 1
    kraj.deletes.count.should == 0
  end
end
