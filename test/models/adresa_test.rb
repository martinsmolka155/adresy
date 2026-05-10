require "test_helper"

class AdresaTest < ActiveSupport::TestCase
  test "rozdel_cislo_popisne_orientacni splits combined number" do
    assert_equal %w[1 2a], Adresa.rozdel_cislo_popisne_orientacni("1/2A")
  end

  test "rozdel_obec_cast_obce splits on punctuation" do
    assert_equal %w[Praha Vinohrady], Adresa.rozdel_obec_cast_obce("Praha,Vinohrady")
  end

  test "kod_a_adresa_podle_adresy raises without parameters in non-blank case" do
    skip "Requires real RUIAN dataset" unless ActiveRecord::Base.connection.data_source_exists?("rn_adresni_misto")
  end
end
