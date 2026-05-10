require 'rails_helper'

RSpec.describe 'Typ#prirad_hodnotu', type: :model do
  # Use Typ::Vusc as a concrete non-abstract subclass for testing.
  # Ruian.ignore_list excludes :marshal_dump= and :nespravne_udaje= globally.
  subject(:obj) { Typ::Vusc.new }

  it 'calls the setter when the attribute is a known public instance method' do
    expect(obj).to receive(:nazev=).with('TestVusc').and_call_original
    obj.send(:prirad_hodnotu, :nazev, 'TestVusc')
    expect(obj.nazev).to eq('TestVusc')
  end

  it 'logs a warning and does NOT raise for unknown XML attributes (F9 regression)' do
    expect(Rails.logger).to receive(:warn).with(/prirad_hodnotu/)
    expect { obj.send(:prirad_hodnotu, :nonexistent_attr, 'val') }.not_to raise_error
  end

  it 'does not raise for globally ignored methods (marshal_dump=)' do
    # marshal_dump= is in the global ignore list — must be silently skipped
    expect { obj.send(:prirad_hodnotu, :marshal_dump, 'anything') }.not_to raise_error
  end

  it 'does not raise for class-level ignored methods (nuts_lau= on Typ::Obec)' do
    # Typ::Obec ignores :nuts_lau= — must be silently skipped
    obec = Typ::Obec.new
    expect { obec.send(:prirad_hodnotu, :nuts_lau, 'CZ01') }.not_to raise_error
  end
end

RSpec.describe 'Typ class methods', type: :model do
  describe '.xml_to_hash' do
    it 'returns nil for a node with nil nodes' do
      node = double('node', nodes: nil, text: nil)
      expect(Typ.xml_to_hash(node)).to be_nil
    end
  end

  describe '#attribute_defined?' do
    it 'returns true for existing column' do
      obj = Typ::Vusc.new
      expect(obj.attribute_defined?(:nazev)).to be true
    end

    it 'returns false for non-existing column' do
      obj = Typ::Vusc.new
      expect(obj.attribute_defined?(:nonexistent_column)).to be false
    end
  end

  describe '#nespravny=' do
    it 'sets nespravny to true when value matches Xml.true' do
      obj = Typ::Vusc.new
      obj.nespravny = Nastaveni::Aktualizace::Xml.true
      expect(obj.nespravny).to be true
    end

    it 'sets nespravny to false for other values' do
      obj = Typ::Vusc.new
      obj.nespravny = 'false'
      expect(obj.nespravny).to be false
    end
  end

  describe '#zmena_grafiky=' do
    it 'sets zmena_grafiky to true when value matches Xml.true' do
      obj = Typ::Vusc.new
      obj.zmena_grafiky = Nastaveni::Aktualizace::Xml.true
      expect(obj.zmena_grafiky).to be true
    end
  end

  describe '.table_name' do
    it 'maps class name to rn_ prefixed table' do
      expect(Typ::Vusc.table_name).to eq('rn_vusc')
      expect(Typ::Obec.table_name).to eq('rn_obec')
    end
  end

  describe '.primary_key' do
    it 'is kod for all Typ subclasses' do
      expect(Typ::Vusc.primary_key).to eq('kod')
      expect(Typ::Obec.primary_key).to eq('kod')
    end
  end
end
