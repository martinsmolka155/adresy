#encoding: utf-8
#create_table "rn_zpusob_ochrany_pozemku", :id => false, :force => true do |t|
#  t.integer "zpusob_ochrany_kod",              :default => 0, :null => false
#  t.integer "parcela_id",         :limit => 8, :default => 0, :null => false
#  t.integer "id_trans_ruian",     :limit => 8
#  t.integer "rizeni_id",          :limit => 8
#end
#
#add_index "rn_zpusob_ochrany_pozemku", ["id_trans_ruian"], :name => "id_trans_ruian"
#add_index "rn_zpusob_ochrany_pozemku", ["parcela_id"], :name => "parcela_id"
#add_index "rn_zpusob_ochrany_pozemku", ["rizeni_id"], :name => "rizeni_id"

FactoryBot.define do

  factory :TypZpusobOchranyPozemku, class: Typ::ZpusobOchranyPozemku do

  end

end