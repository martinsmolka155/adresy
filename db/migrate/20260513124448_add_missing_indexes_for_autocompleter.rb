class AddMissingIndexesForAutocompleter < ActiveRecord::Migration[8.0]
  # Production tables (rn_*) only have PRIMARY KEY despite schema.rb declaring
  # full FK + name indexes. Without these indexes, /autocompleter queries do
  # full scans of rn_adresni_misto (~3M rows) — measured 8s for "Olo" prefix.
  # ALGORITHM=INPLACE + LOCK=NONE = online DDL, SELECTs not blocked.
  disable_ddl_transaction!

  INDEXES = [
    [:rn_obec,             :nazev,                    "nazev"],
    [:rn_obec,             :okres_kod,                "okres_kod"],
    [:rn_cast_obce,        :nazev,                    "nazev"],
    [:rn_cast_obce,        :obec_kod,                 "obec_kod"],
    [:rn_ulice,            :nazev,                    "nazev"],
    [:rn_ulice,            :obec_kod,                 "obec_kod"],
    [:rn_stavebni_objekt,  :cobce_kod,                "cobce_kod"],
    [:rn_adresni_misto,    :stavobj_kod,              "stavobj_kod"],
    [:rn_adresni_misto,    :ulice_kod,                "ulice_kod"],
    [:rn_adresni_misto,    :adrp_psc,                 "adrp_psc"],
    [:rn_adresni_misto,    :cislo_domovni,            "cislo_domovni"],
    [:rn_adresni_misto,    :cislo_orientacni_hodnota, "cislo_orientacni_hodnota"],
    [:rn_okres,            :kraj_kod,                 "kraj_kod"],
  ].freeze

  def up
    INDEXES.each do |table, column, name|
      next if index_exists?(table, column, name: name)
      say_with_time "add_index #{table}.#{column}" do
        add_index table, column, name: name, algorithm: :inplace
      end
    end
  end

  def down
    INDEXES.reverse_each do |table, _column, name|
      next unless index_exists?(table, nil, name: name)
      remove_index table, name: name
    end
  end
end
