class AddColumnDatumVzniku < ActiveRecord::Migration
#  http://www.cuzk.cz/Uvod/Produkty-a-sluzby/RUIAN/2-Poskytovani-udaju-RUIAN-ISUI-VDP/Vymenny-format-RUIAN/Vymenny-format-RUIAN-(VFR)/Novinky-VFR-1_6-v-RUIAN-1_6.aspx
  def up
    add_column :rn_cast_obce,            :datum_vzniku, :date, :default => nil, :null => true
    add_column :rn_katastralni_uzemi,    :datum_vzniku, :date, :default => nil, :null => true
    add_column :rn_kraj,                 :datum_vzniku, :date, :default => nil, :null => true
    add_column :rn_momc,                 :datum_vzniku, :date, :default => nil, :null => true
    add_column :rn_mop,                  :datum_vzniku, :date, :default => nil, :null => true
    add_column :rn_obec,                 :datum_vzniku, :date, :default => nil, :null => true
    add_column :rn_okres,                :datum_vzniku, :date, :default => nil, :null => true
    add_column :rn_orp,                  :datum_vzniku, :date, :default => nil, :null => true
    add_column :rn_pou,                  :datum_vzniku, :date, :default => nil, :null => true
    add_column :rn_region_soudrznosti,   :datum_vzniku, :date, :default => nil, :null => true
    add_column :rn_spravni_obvod,        :datum_vzniku, :date, :default => nil, :null => true
    add_column :rn_stat,                 :datum_vzniku, :date, :default => nil, :null => true
    add_column :rn_vusc,                 :datum_vzniku, :date, :default => nil, :null => true
    add_column :rn_zsj,                  :datum_vzniku, :date, :default => nil, :null => true
  end

  def down
    remove_column :rn_cast_obce,            :datum_vzniku
    remove_column :rn_katastralni_uzemi,    :datum_vzniku
    remove_column :rn_kraj,                 :datum_vzniku
    remove_column :rn_momc,                 :datum_vzniku
    remove_column :rn_mop,                  :datum_vzniku
    remove_column :rn_obec,                 :datum_vzniku
    remove_column :rn_okres,                :datum_vzniku
    remove_column :rn_orp,                  :datum_vzniku
    remove_column :rn_pou,                  :datum_vzniku
    remove_column :rn_region_soudrznosti,   :datum_vzniku
    remove_column :rn_spravni_obvod,        :datum_vzniku
    remove_column :rn_stat,                 :datum_vzniku
    remove_column :rn_vusc,                 :datum_vzniku
    remove_column :rn_zsj,                  :datum_vzniku
  end
end