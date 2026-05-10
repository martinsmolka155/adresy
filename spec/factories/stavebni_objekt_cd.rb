#encoding: utf-8
#create_table "rn_stavebni_objekt_cd", :id => false, :force => true do |t|
#  t.integer "kod",           :default => 0, :null => false
#  t.integer "cislo_domovni", :default => 0, :null => false
#  t.integer "cobce_kod"
#end
#
#add_index "rn_stavebni_objekt_cd", ["cobce_kod"], :name => "cobce_kod"

FactoryBot.define do

  factory :TypStavebniObjektCd, class: Typ::StavebniObjektCd do
    sequence(:cislo_domovni) {|n| n }
  end

end