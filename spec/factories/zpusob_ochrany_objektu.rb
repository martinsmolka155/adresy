#encoding: utf-8
#create_table "rn_zpusob_ochrany_objektu", :id => false, :force => true do |t|
#  t.integer "stavobj_kod",                     :default => 0, :null => false
#  t.integer "zpusob_ochrany_kod",              :default => 0, :null => false
#  t.integer "id_trans_ruian",     :limit => 8
#  t.integer "rizeni_id",          :limit => 8
#end
#
#add_index "rn_zpusob_ochrany_objektu", ["id_trans_ruian"], :name => "id_trans_ruian"

FactoryBot.define do

  factory :TypZpusobOchranyObjektu, class: Typ::ZpusobOchranyObjektu do

  end

end