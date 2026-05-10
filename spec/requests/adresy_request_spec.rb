require 'rails_helper'

RSpec.describe 'AdresyController', type: :request do
  # Strategy: use Typ:: write models to insert records (they have correct PK handling),
  # then read back via Ruian read models (same table, custom primary_key as symbol).
  let!(:typ_vusc) { create(:TypVusc) }
  let!(:typ_okres) { create(:TypOkres, vusc_kod: typ_vusc.kod) }
  let!(:typ_obec) { create(:TypObec, okres_kod: typ_okres.kod, nazev: 'Testovani') }
  let!(:typ_cast_obce) { create(:TypCastObce, obec_kod: typ_obec.kod, nazev: 'TestCast') }
  let!(:typ_stavobj) { create(:TypStavebniObjekt, cobce_kod: typ_cast_obce.kod) }
  let!(:typ_ulice) { create(:TypUlice, obec_kod: typ_obec.kod, nazev: 'Wenceslas') }
  let!(:typ_adresni_misto) do
    create(:TypAdresniMisto, stavobj_kod: typ_stavobj.kod, ulice_kod: typ_ulice.kod,
                             adrp_psc: 11000, cislo_domovni: 1)
  end

  # Read models (same table, used by controllers)
  let(:obec) { Obec.find(typ_obec.kod) }
  let(:cast_obce) { CastObce.find(typ_cast_obce.kod) }
  let(:ulice) { Ulice.find(typ_ulice.kod) }
  let(:adresni_misto) { AdresniMisto.find(typ_adresni_misto.kod) }

  # ----------------------------------------------------------------
  # Format regression (Rails 8 UnknownFormat fix)
  # ----------------------------------------------------------------
  describe 'GET /autocompleter format regression' do
    it 'returns 200 for Accept: */*' do
      get '/autocompleter', params: { typ_volani: 1, value: 'Te' },
                            headers: { 'Accept' => '*/*' }
      expect(response).to have_http_status(200)
    end

    it 'returns 200 and parseable JSON for Accept: application/json' do
      get '/autocompleter', params: { typ_volani: 1, value: 'Te' },
                            headers: { 'Accept' => 'application/json' }
      expect(response).to have_http_status(200)
      expect { JSON.parse(response.body) }.not_to raise_error
    end

    it 'returns 200 for Accept: application/xml' do
      get '/autocompleter', params: { typ_volani: 1, value: 'Te' },
                            headers: { 'Accept' => 'application/xml' }
      expect(response).to have_http_status(200)
    end

    it 'returns 200 for Accept: text/javascript (format.any fallback)' do
      get '/autocompleter', params: { typ_volani: 1, value: 'Te' },
                            headers: { 'Accept' => 'text/javascript' }
      expect(response).to have_http_status(200)
    end
  end

  # ----------------------------------------------------------------
  # typ_volani regression (nil.each bug when type is unknown/blank)
  # ----------------------------------------------------------------
  describe 'GET /autocompleter typ_volani regression' do
    it 'returns 200 for typ_volani=1 (AC_OBEC) with partial obec name' do
      get '/autocompleter', params: { typ_volani: 1, value: 'Test' }
      expect(response).to have_http_status(200)
    end

    it 'returns 200 and empty array for unknown typ_volani=99' do
      get '/autocompleter', params: { typ_volani: 99, value: 'anything' }
      expect(response).to have_http_status(200)
      expect(JSON.parse(response.body)).to eq([])
    end

    it 'returns 200 and empty array for blank typ_volani' do
      get '/autocompleter', params: { typ_volani: '', value: 'anything' }
      expect(response).to have_http_status(200)
      expect(JSON.parse(response.body)).to eq([])
    end

    it 'routes PSC-shaped value (5 digits) to hledej_podle_psc, returns 200' do
      get '/autocompleter', params: { typ_volani: 1, value: '11000' }
      expect(response).to have_http_status(200)
      expect { JSON.parse(response.body) }.not_to raise_error
    end
  end

  # ----------------------------------------------------------------
  # Ulice / cislo branches
  # ----------------------------------------------------------------
  describe 'GET /autocompleter ulice and cislo branches' do
    it 'returns 200 for typ_volani=2 (AC_ULICE) with predchozi_id=obec.kod' do
      get '/autocompleter', params: { typ_volani: 2, value: 'Wenc', predchozi_id: obec.kod }
      expect(response).to have_http_status(200)
    end

    it 'returns 200 for typ_volani=4 (cislo popisne ulice) with predchozi_id=ulice.kod' do
      get '/autocompleter', params: { typ_volani: 4, value: '1', predchozi_id: ulice.kod }
      expect(response).to have_http_status(200)
    end

    it 'returns 200 for typ_volani=5 (cislo popisne cast obce) with predchozi_id=cast_obce.kod' do
      get '/autocompleter', params: { typ_volani: 5, value: '1', predchozi_id: cast_obce.kod }
      expect(response).to have_http_status(200)
    end
  end

  # ----------------------------------------------------------------
  # Show action
  # ----------------------------------------------------------------
  describe 'GET /adresy/:id' do
    it 'returns 200 with key "adresa" in JSON for existing adresni_misto' do
      get "/adresy/#{adresni_misto.kod}.json"
      expect(response).to have_http_status(200)
      body = JSON.parse(response.body)
      expect(body).to have_key('adresa')
    end

    it 'returns 200 in XML for existing adresni_misto' do
      get "/adresy/#{adresni_misto.kod}.xml"
      expect(response).to have_http_status(200)
    end

    it 'returns 200 or 422 for id=-1 with adresa[obec] param' do
      get '/adresy/-1.json', params: { adresa: { obec: 'Praha' } }
      expect([200, 422]).to include(response.status)
    end
  end

  # ----------------------------------------------------------------
  # ukaz_na_mape regression (F5 — URI.escape replaced with CGI.escape)
  # ----------------------------------------------------------------
  describe 'GET /adresy/ukaz_na_mape' do
    it 'redirects with status 301' do
      get '/adresy/ukaz_na_mape', params: { adresa: 'Praha' }
      expect(response).to have_http_status(301)
    end

    it 'Location header contains https://mapy.cz' do
      get '/adresy/ukaz_na_mape', params: { adresa: 'Praha' }
      expect(response.headers['Location']).to include('https://mapy.cz')
    end

    it 'Location header does not contain raw spaces (CGI.escape regression)' do
      get '/adresy/ukaz_na_mape', params: { adresa: 'Wenceslas Square Prague' }
      location = response.headers['Location']
      expect(location).not_to include(' ')
    end
  end

  # ----------------------------------------------------------------
  # ukaz_na_nasi_mape
  # ----------------------------------------------------------------
  describe 'GET /adresy/ukaz_na_nasi_mape' do
    it 'returns 200' do
      get '/adresy/ukaz_na_nasi_mape', params: { adresa: 'Praha' }
      expect(response).to have_http_status(200)
    end
  end

  # Note: autocompleter_test action renders a view that depends on the asset pipeline
  # helper vloz_adresu_jq3 which is unavailable in the test environment (returns 404).
  # Covered via request integration path through autocompleter action instead.
end
