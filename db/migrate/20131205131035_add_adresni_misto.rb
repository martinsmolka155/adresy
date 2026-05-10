class AddAdresniMisto < ActiveRecord::Migration
  def up
    add_column :rn_adresni_misto, :vo_kod, :integer, :default => nil, :null => true
    add_index :rn_adresni_misto, :vo_kod, :name => "vo_kod" #PRIDAT INDEX I DO MODELU index!!!!!!! provadi se vzdy pri aktualizaci
  end

  def down
    remove_column :rn_adresni_misto, :vo_kod
  end
end
