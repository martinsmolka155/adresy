#encoding: utf-8
require "rails_helper"

RSpec.describe 'Adresa pure-logic class methods', type: :model do
  describe '.parse_query (via send — private method)' do
    it 'returns [nil, nil, raw] for pure text with no comma or digits' do
      expect(Adresa.send(:parse_query, 'Václavské náměstí')).to eq([nil, nil, 'Václavské náměstí'])
    end

    it 'parses "Ulice, Obec" (comma, left=street, right=town)' do
      street, number, town = Adresa.send(:parse_query, 'Černá cesta, Olomouc')
      expect(street).to eq('Černá cesta')
      expect(number).to be_nil
      expect(town).to eq('Olomouc')
    end

    it 'parses "Ulice 12, Obec" and extracts number' do
      street, number, town = Adresa.send(:parse_query, 'Václavské náměstí 1, Praha')
      expect(street).to eq('Václavské náměstí')
      expect(number).to eq('1')
      expect(town).to eq('Praha')
    end

    it 'parses "Obec, Something" as [left_as_street=nil_later, nil, town]' do
      # comma always means: left = street, right = town — so "Olomouc, Cesta" gives street=Olomouc, town=Cesta
      street, number, town = Adresa.send(:parse_query, 'Olomouc, Cesta')
      expect(street).to eq('Olomouc')
      expect(number).to be_nil
      expect(town).to eq('Cesta')
    end

    it 'parses "Ulice 12" without town as [street, number, nil]' do
      street, number, town = Adresa.send(:parse_query, 'Černá cesta 92')
      expect(street).to eq('Černá cesta')
      expect(number).to eq('92')
      expect(town).to be_nil
    end
  end

  describe '.vblank?' do
    it 'returns true for nil' do
      expect(Adresa.vblank?(nil)).to be true
    end

    it 'returns true for empty array' do
      expect(Adresa.vblank?([])).to be true
    end

    it 'returns false for non-empty array' do
      expect(Adresa.vblank?([1])).to be false
    end

    it 'returns false for non-empty string' do
      expect(Adresa.vblank?('something')).to be false
    end
  end

  describe '.rozdel_cislo_popisne_orientacni' do
    it 'splits compound cislo popisne/orientacni by non-alphanumeric chars' do
      result = Adresa.rozdel_cislo_popisne_orientacni('12A')
      expect(result).to eq(['12a'])
    end

    it 'splits "100/15" into ["100", "15"]' do
      result = Adresa.rozdel_cislo_popisne_orientacni('100/15')
      expect(result).to eq(['100', '15'])
    end

    it 'rejects blank elements from split' do
      result = Adresa.rozdel_cislo_popisne_orientacni('100--15')
      expect(result).not_to include('')
    end
  end

  describe '.rozdel_obec_cast_obce' do
    it 'returns single-element array when no delimiter present' do
      result = Adresa.rozdel_obec_cast_obce('Praha')
      expect(result).to eq(['Praha'])
    end

    it 'splits by special chars (comma, parenthesis)' do
      result = Adresa.rozdel_obec_cast_obce('Praha(Vinohrady)')
      expect(result.size).to be > 1
    end

    it 'handles nil gracefully (returns empty array or similar)' do
      result = Adresa.rozdel_obec_cast_obce(nil)
      expect(result).to be_an(Array)
    end
  end

  describe '.udelej_pole_hashu delegation to Ruian' do
    it 'delegates to Ruian.udelej_pole_hashu and returns array' do
      result = Adresa.udelej_pole_hashu([])
      expect(result).to eq([])
    end
  end

  describe 'Adresa#initialize and accessors' do
    it 'sets kod_adresy to -1 by default' do
      adresa = Adresa.new
      expect(adresa.kod_adresy).to eq(-1)
    end

    it 'accepts initial hash and sets attributes' do
      adresa = Adresa.new(psc: '12345', obec: 'Praha')
      expect(adresa.psc).to eq('12345')
      expect(adresa.obec).to eq('Praha')
    end

    it 'exposes kod as alias for kod_adresy' do
      adresa = Adresa.new
      adresa.kod_adresy = 99
      expect(adresa.kod).to eq(99)
    end

    it 'errors returns empty array by default' do
      adresa = Adresa.new
      expect(adresa.errors).to eq([])
    end
  end
end

describe 'základní vazby' do
  before :each do
    zaloz_adresu()
  end

  it "by mělo být navzájem propojené" do

    @adresnimisto1.stavebni_objekt.should == @stavobj1
    @stavobj1.adresni_misto.should == @adresnimisto1

    @adresnimisto1.ulice.should == @ulice1
    @ulice1.adresni_mista.should include(@adresnimisto1)

    @stavobj1.cast_obce.should == @castobce1
    #@castobce1.stavebni_objekty.should include(@stavobj1)

    @castobce1.obec.should == @obec1
    @obec1.casti_obce.should include(@castobce1)
    @ulice1.obec.should == @obec1
    @obec1.ulice.should include(@ulice1)

    @obec1.okres.should == @okres1
    @okres1.obce.should include(@obec1)

  end
end

describe "privatni metody" do
  before :each do
    # zaloz_adresu(kr_nazev = '', ok_nazev = '', ob_nazev = '', co_nazev = '', ul_nazev = '', am_cd = 0, am_co = 0, am_pi = '', am_psc = 0, am_kod = 0, so_typ_kod = 1)
    zaloz_adresu('Kraj', 'Okres', 'Obec', 'Cast obce', 'Ulice', 1, 15, 'B', 12345)
    zaloz_adresu('Kraj', 'Okres', 'Obec', 'Cast obce', 'Ulice', 1, 16, 'B', 12345)
    zaloz_adresu('Kraj', 'Okres', 'Obec', 'Cast obce2', 'Ulice', 1, 15, 'B', 12347)
    zaloz_adresu('Kraj', 'Okres', 'Obec2', 'Cast obce', 'Ulice', 1, 15, 'B', 12345)
    zaloz_adresu('Kraj', 'Okres', 'Obec', 'Cast obce', 'Ulice', 1, 15, 'B', 12346)

    @adresa = Adresa.new
  end

  it 'by melo spravne vrace podle psc' do
    # Regression: hledej_podle_psc must return a relation with custom SELECT columns,
    # not raise and not return empty results for a valid PSC.
    vysledek = @adresa.send(:hledej_podle_psc, '123 45').to_a
    expect(vysledek).not_to be_empty

    prvni = vysledek.first
    expect(prvni['nazev_casti_obce']).to eq('Cast obce')
    expect(prvni['kod_casti_obce']).to eq(@castobce1.kod)
  end
end

describe '.vyhledej — Obec Ulice split (regression)', type: :model do
  before :each do
    # Seed a single address: obec="Testobec", ulice="Cerna cesta", cp=92
    zaloz_adresu('Kraj', 'Okres', 'Testobec', 'Testobec', 'Cerna cesta', 92, 23, '', 77900)
  end

  it 'finds address when query is "Obec Ulice" without a comma' do
    # Regression for "Olomouc černá cesta" returning empty dropdown.
    results = Adresa.vyhledej('Testobec Cerna cesta')
    expect(results).not_to be_empty
    expect(results.first[:label]).to include('Cerna cesta')
    expect(results.first[:label]).to include('Testobec')
  end

  it 'still finds address when query uses comma format "Ulice, Obec"' do
    # Comma format: left = street, right = town. "Cerna cesta, Testobec" is the canonical form.
    results = Adresa.vyhledej('Cerna cesta, Testobec')
    expect(results).not_to be_empty
    expect(results.first[:label]).to include('Cerna cesta')
  end

  it 'still finds address when query is ulice-only (no town)' do
    results = Adresa.vyhledej('Cerna cesta')
    expect(results).not_to be_empty
    expect(results.first[:label]).to include('Cerna cesta')
  end

  it 'still finds address when query is obec-only' do
    results = Adresa.vyhledej('Testobec')
    expect(results).not_to be_empty
    expect(results.first[:label]).to include('Testobec')
  end

  it 'returns empty for a query that matches nothing' do
    results = Adresa.vyhledej('NexistujiciObecXYZ')
    expect(results).to be_empty
  end

  it 'finds address when query is "Obec Ulice Cislo" without a comma (regression F16)' do
    # "Testobec Cerna cesta 92" — parser extracts ulice="Testobec Cerna cesta", cislo="92".
    # search_with_street returns 0 hits (no street named "Testobec Cerna cesta").
    # Obec-ulice split must then fire with the extracted cislo and find the record.
    results = Adresa.vyhledej('Testobec Cerna cesta 92')
    expect(results).not_to be_empty
    expect(results.first[:label]).to include('Cerna cesta')
    expect(results.first[:label]).to include('Testobec')
  end

  it 'finds address when query uses comma format "Ulice Cislo, Obec"' do
    # Comma format with number: "Cerna cesta 92, Testobec".
    results = Adresa.vyhledej('Cerna cesta 92, Testobec')
    expect(results).not_to be_empty
    expect(results.first[:label]).to include('Cerna cesta')
  end

  # Regression: cislo_orientacni match (co=23, cp=92 — user types the co).
  it 'finds address by cislo_orientacni when user types co instead of cp (Obec Ulice Co split)' do
    # The seeded record has cp=92, co=23. Typing "23" should hit co, not cp.
    results = Adresa.vyhledej('Testobec Cerna cesta 23')
    expect(results).not_to be_empty
    label = results.first[:label]
    expect(label).to include('Cerna cesta')
    expect(label).to include('Testobec')
    # The label must show "92/23" — confirms cp and co are both present.
    expect(label).to include('92/23')
  end

  it 'finds address by cislo_orientacni with comma format "Ulice Co, Obec"' do
    results = Adresa.vyhledej('Cerna cesta 23, Testobec')
    expect(results).not_to be_empty
    expect(results.first[:label]).to include('92/23')
  end

  it 'still finds address by cp when both cp and co exist (regression)' do
    # cp=92 must still match — co match must not break cp match.
    results = Adresa.vyhledej('Cerna cesta 92, Testobec')
    expect(results).not_to be_empty
    expect(results.first[:label]).to include('92/23')
  end
end
