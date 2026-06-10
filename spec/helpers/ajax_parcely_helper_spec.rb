require 'rails_helper'

RSpec.describe AjaxParcelyHelper, type: :helper do
  describe '#vloz_parcelu_jq' do
    it 'reads the parcela from the instance variable named by id' do
      assign(:parcela_test, Parcela.new(kmenove_cislo: 123, poddeleni_cisla: 4))

      html = helper.vloz_parcelu_jq('parcela_test')

      expect(html).to include('value="123/4"')
    end

    it 'falls back to a blank Parcela when the instance variable is unset' do
      html = helper.vloz_parcelu_jq('parcela_neexistuje')

      expect(html).to include('class="adresni_tabulka neuplna"')
    end
  end
end
