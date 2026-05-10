require 'rails_helper'

RSpec.describe 'KatastralniUzemiController', type: :request do
  # KatastralniUzemi does not require a parent Obec to be valid (no belongs_to Obec),
  # so we can create it directly.
  let!(:typ_katuz) { create(:TypKatastralniUzemi, kod: 610828, nazev: 'Olomouc') }

  # ----------------------------------------------------------------
  # Index (search) action
  # ----------------------------------------------------------------
  describe 'GET /katastralni_uzemi' do
    it 'returns 200 for nazev search with partial match' do
      get '/katastralni_uzemi.json', params: { katastralni_uzemi: { nazev: 'Olo' } }
      expect(response).to have_http_status(200)
      body = JSON.parse(response.body)
      expect(body).to be_an(Array)
      expect(body.map { |r| r['kod'] }).to include(610828)
    end

    it 'returns 200 for cislo search and includes the correct kod' do
      get '/katastralni_uzemi.json', params: { katastralni_uzemi: { cislo: '610828' } }
      expect(response).to have_http_status(200)
      body = JSON.parse(response.body)
      expect(body.map { |r| r['kod'] }).to include(610828)
    end

    it 'returns 200 and empty array when both params are blank' do
      get '/katastralni_uzemi.json', params: { katastralni_uzemi: { nazev: '', cislo: '' } }
      expect(response).to have_http_status(200)
      body = JSON.parse(response.body)
      expect(body).to eq([])
    end
  end

  # ----------------------------------------------------------------
  # Validator (F3 regression: head :im_used / head :not_found)
  # ----------------------------------------------------------------
  describe 'GET /katuz_validator' do
    it 'returns 226 (im_used) when katuz is found by cislo — regression F3' do
      get '/katuz_validator', params: { katastralni_uzemi: { cislo: '610828' } }
      expect(response).to have_http_status(226)
    end

    it 'returns 404 when katuz is not found — regression F3' do
      get '/katuz_validator', params: { katastralni_uzemi: { cislo: '999999' } }
      expect(response).to have_http_status(404)
    end
  end
end
