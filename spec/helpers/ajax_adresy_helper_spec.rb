require 'rails_helper'

RSpec.describe AjaxAdresyHelper, type: :helper do
  describe '#vloz_adresu_jq3' do
    it 'reads the address from the instance variable named by id' do
      assign(:adresa_test, Adresa.new(obec: 'Olomouc', ulice: 'U stavu', cislo_popisne: '72'))

      html = helper.vloz_adresu_jq3('adresa_test')

      expect(html).to include('value="Olomouc"')
      expect(html).to include('value="U stavu"')
    end

    it 'falls back to a blank Adresa when the instance variable is unset' do
      html = helper.vloz_adresu_jq3('adresa_neexistuje')

      expect(html).to include('class="adresni_tabulka neuplna"')
    end
  end
end
