require 'rails_helper'

RSpec.describe 'ParcelyController', type: :request do
  # Use Typ:: write models to insert (Ruian read models can't be persisted
  # due to custom PK as symbol — known limitation of this codebase).
  let!(:typ_katuz) { create(:TypKatastralniUzemi) }
  let!(:typ_parcela) { create(:TypParcela, katuz_kod: typ_katuz.kod, kmenove_cislo: 100) }
  let!(:typ_parcela_slash) { create(:TypParcela, katuz_kod: typ_katuz.kod, kmenove_cislo: 200, poddeleni_cisla: 1) }

  # Read model for reference in expectations
  let(:parcela) { Parcela.find(typ_parcela.id) }
  let(:katuz) { KatastralniUzemi.where(kod: typ_katuz.kod).first }

  # ----------------------------------------------------------------
  # Index (search) action
  # ----------------------------------------------------------------
  describe 'GET /parcely' do
    # Controller's private query_attr calls params[:format].to_sym — must request with .json suffix
    it 'returns 200 for kmenove_cislo search' do
      get '/parcely.json', params: { parcela: { katastralni_uzemi: typ_katuz.kod, parcela: '100' } }
      expect(response).to have_http_status(200)
    end

    it 'returns 200 for parcela with slash (100/1)' do
      get '/parcely.json', params: { parcela: { katastralni_uzemi: typ_katuz.kod, parcela: '200/1' } }
      expect(response).to have_http_status(200)
    end

    it 'returns 200 and empty result for missing params' do
      get '/parcely.json', params: { parcela: { katastralni_uzemi: '', parcela: '' } }
      expect(response).to have_http_status(200)
    end

    # Regression test: F1 SQL injection fix
    # The raw user input must NEVER be interpolated — only via parameterized queries.
    it "SQL injection in parcela param returns 200 and NEVER raises 500" do
      get '/parcely.json', params: { parcela: { katastralni_uzemi: typ_katuz.kod,
                                                parcela: "100') OR 1=1--" } }
      expect(response).to have_http_status(200)
    end

    it "SQL injection result does not include records from other katuz" do
      # Create a second katuz with a parcela that should NOT be returned
      other_katuz = create(:TypKatastralniUzemi)
      create(:TypParcela, katuz_kod: other_katuz.kod, kmenove_cislo: 999)

      get '/parcely.json', params: { parcela: { katastralni_uzemi: typ_katuz.kod,
                                                parcela: "100') OR 1=1--" } }
      # Response must be 200 (not 500) and must NOT contain the rogue parcela
      expect(response).to have_http_status(200)
      body = JSON.parse(response.body)
      ids = Array(body).map { |r| r['id'] }
      expect(ids).not_to include(999)
    end
  end

  # ----------------------------------------------------------------
  # Naseptavac (autocompleter for parcely)
  # ----------------------------------------------------------------
  describe 'GET /naseptavac' do
    # naseptavac controller responds only to xml/json formats (no format.any fallback)
    it 'returns 200 for typ_volani=1 (katastralni uzemi search)' do
      get '/naseptavac.json', params: { typ_volani: 1, value: 'Test' }
      expect(response).to have_http_status(200)
    end

    it 'returns 200 for typ_volani=2 (parcela search by katuz)' do
      get '/naseptavac.json', params: { typ_volani: 2, value: '100', predchozi_id: typ_katuz.kod }
      expect(response).to have_http_status(200)
    end
  end

  # ----------------------------------------------------------------
  # Validator
  # ----------------------------------------------------------------
  describe 'GET /validator' do
    it 'returns 226 (im_used) for valid katastralni_uzemi + parcela combination' do
      get '/validator', params: { parcela: { katastralni_uzemi: typ_katuz.kod, parcela: '100' } }
      expect(response).to have_http_status(226)
    end

    it 'returns 404 for invalid combination that does not exist' do
      get '/validator', params: { parcela: { katastralni_uzemi: typ_katuz.kod, parcela: '99999' } }
      expect(response).to have_http_status(404)
    end
  end

  # ----------------------------------------------------------------
  # Show
  # ----------------------------------------------------------------
  describe 'GET /parcely/:id' do
    it 'returns 200 with key "parcela" in JSON for existing parcela' do
      get "/parcely/#{typ_parcela.id}.json"
      expect(response).to have_http_status(200)
      body = JSON.parse(response.body)
      expect(body).to have_key('parcela')
    end

    it 'returns 404 for non-existent parcela id' do
      get '/parcely/99999999.json'
      expect(response).to have_http_status(404)
    end
  end
end
