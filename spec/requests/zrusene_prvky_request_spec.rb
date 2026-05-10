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
  end
end
