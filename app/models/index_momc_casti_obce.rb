class IndexMomcCastiObce < ActiveRecord::Base
  belongs_to :momc, foreign_key: :momc_kod, primary_key: :kod
  belongs_to :cast_obce, foreign_key: :cobce_kod, primary_key: :kod

  # class CreateWiewIndexMomcCastiObce < ActiveRecord::Migration
  #   def up
  #     execute <<-SQL
  #       DROP TABLE IF EXISTS index_momc_casti_obce;
  #       CREATE TABLE index_momc_casti_obce AS
  #       SELECT DISTINCT mc.kod AS momc_kod, co.kod AS cobce_kod
  #       FROM `rn_cast_obce` co
  #       JOIN `rn_stavebni_objekt` so ON so.cobce_kod = co.kod
  #       JOIN `rn_momc` mc ON mc.kod = so.momc_kod;
  #       ALTER TABLE index_momc_casti_obce ADD INDEX (momc_kod);
  #     SQL
  #   end
  #
  #   def down
  #     drop_table :index_momc_casti_obce
  #   end
  # end
end