class ChangeIdPrvkuInZrusenePrvky < ActiveRecord::Migration[5.0]
  def change
    change_column :zrusene_prvky, :id_prvku, :bigint
  end
end
