#encoding: utf-8
# Note: This was a legacy controller spec using the old RSpec Rails 3 API
# (get :action, {params_hash}). Rewritten as request specs using current Rails 8 API.
# Functional regression coverage moved to spec/requests/adresy_request_spec.rb.
require "rails_helper"

RSpec.describe AdresyController, type: :controller do
  # Build minimal address hierarchy
  let!(:typ_vusc) { create(:TypVusc) }
  let!(:typ_okres) { create(:TypOkres, vusc_kod: typ_vusc.kod) }
  let!(:typ_obec) { create(:TypObec, okres_kod: typ_okres.kod, nazev: 'Olomouc') }
  let!(:typ_cast_obce) { create(:TypCastObce, obec_kod: typ_obec.kod, nazev: 'Cernovi') }
  let!(:typ_stavobj) { create(:TypStavebniObjekt, cobce_kod: typ_cast_obce.kod) }
  let!(:typ_ulice) { create(:TypUlice, obec_kod: typ_obec.kod, nazev: 'U stavu') }
  let!(:typ_am) do
    create(:TypAdresniMisto, stavobj_kod: typ_stavobj.kod, ulice_kod: typ_ulice.kod,
                             adrp_psc: 77900, cislo_domovni: 72, cislo_orientacni_hodnota: 15)
  end

  describe 'GET #show with id=-1 and empty adresa params' do
    it 'returns 422 (unprocessable_entity) — no params means invalid request' do
      get :show, params: { format: 'xml', id: -1, adresa: {} }
      expect(response).to have_http_status(:unprocessable_entity)
    end
  end

  describe 'GET #show with id=-1 and valid adresa params' do
    it 'returns 200 and finds the address' do
      get :show, params: { format: 'xml', id: -1,
                           adresa: { obec: 'Olomouc', ulice: 'U stavu', cislo_popisne: 72 } }
      expect(response).to have_http_status(:ok)
    end
  end

  describe 'GET #show with valid am kod' do
    it 'returns 200 for existing adresni_misto' do
      get :show, params: { format: 'xml', id: typ_am.kod }
      expect(response).to have_http_status(:ok)
    end
  end
end
