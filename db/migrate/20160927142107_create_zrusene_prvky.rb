class CreateZrusenePrvky < ActiveRecord::Migration[5.0]
  def change
    create_table :zrusene_prvky do |t|
      t.string :typ_prvku
      t.integer :id_prvku
      t.date :datum_zruseni
    end

    add_index :zrusene_prvky, :typ_prvku
    add_index :zrusene_prvky, :id_prvku
  end
end
