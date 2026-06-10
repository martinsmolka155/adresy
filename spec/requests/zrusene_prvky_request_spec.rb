require 'rails_helper'

RSpec.describe 'ZrusenePrvkyController', type: :request do
  # ----------------------------------------------------------------
  # Index — paginated list
  # ----------------------------------------------------------------
  describe 'GET /zrusene_prvky' do
    it 'returns 200' do
      get '/zrusene_prvky'
      expect(response).to have_http_status(200)
    end
  end

  # ----------------------------------------------------------------
  # Help page
  # ----------------------------------------------------------------
  describe 'GET /help/zrusene_prvky/popis_sluzby' do
    it 'returns 200' do
      get '/help/zrusene_prvky/popis_sluzby'
      expect(response).to have_http_status(200)
    end
  end

  # ----------------------------------------------------------------
  # Nacti (used by external consumers for delta sync)
  # ----------------------------------------------------------------
  describe 'GET /zrusene_prvky/nacti/:datum' do
    it 'returns 200 in JSON with expected keys' do
      get '/zrusene_prvky/nacti/2020-01-01.json'
      expect(response).to have_http_status(200)
      body = JSON.parse(response.body)
      expect(body).to have_key('zrusene_adresni_mista')
      expect(body).to have_key('zrusene_parcely')
      expect(body).to have_key('zrusene_stavebni_objekty')
    end

    it 'returns 200 in XML' do
      get '/zrusene_prvky/nacti/2020-01-01.xml'
      expect(response).to have_http_status(200)
    end

    it 'returns 400 for a malformed date instead of crashing' do
      get '/zrusene_prvky/nacti/foobar.json'
      expect(response).to have_http_status(400)
    end
  end

  # ----------------------------------------------------------------
  # Create — id_prvku must be persisted from the form
  # ----------------------------------------------------------------
  describe 'POST /zrusene_prvky' do
    it 'persists id_prvku submitted in the form' do
      expect {
        post '/zrusene_prvky', params: { zruseny_prvek: {
          typ_prvku: 'Typ::AdresniMisto', id_prvku: 123456, datum_zruseni: '2020-01-01'
        } }
      }.to change(ZrusenyPrvek, :count).by(1)

      expect(ZrusenyPrvek.last.id_prvku).to eq(123456)
    end
  end
end
