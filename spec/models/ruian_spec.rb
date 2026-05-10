require 'rails_helper'

# Minimal stub that mimics an AR record with an attributes hash for udelej_pole_hashu
class FakeRow
  def initialize(attrs)
    @attrs = attrs
  end

  def [](key)
    @attrs[key.to_s]
  end

  def attributes
    @attrs
  end

  def self.name
    'FakeRow'
  end
end

RSpec.describe 'Ruian.udelej_pole_hashu', type: :model do
  # Build minimal fake rows that respond to #attributes and #['kod_ulice']
  def make_row(attrs)
    FakeRow.new(attrs)
  end

  it 'returns empty array for empty input' do
    result = Ruian.udelej_pole_hashu([])
    expect(result).to eq([])
  end

  it 'caps result to size limit when size > 0' do
    rows = Array.new(10) { |i| make_row('kod_ulice' => nil, 'nazev' => "Row #{i}") }
    result = Ruian.udelej_pole_hashu(rows, 3)
    expect(result.size).to eq(3)
  end

  it 'returns all rows when size is 0 (unlimited)' do
    rows = Array.new(5) { |i| make_row('kod_ulice' => nil, 'nazev' => "Row #{i}") }
    result = Ruian.udelej_pole_hashu(rows, 0)
    expect(result.size).to eq(5)
  end

  it 'deduplicates rows by kod_ulice and merges nazev_casti_obce' do
    shared_kod_ulice = 12345
    rows = [
      make_row('kod_ulice' => shared_kod_ulice.to_s, 'nazev_casti_obce' => 'CastA'),
      make_row('kod_ulice' => shared_kod_ulice.to_s, 'nazev_casti_obce' => 'CastB')
    ]
    result = Ruian.udelej_pole_hashu(rows)
    expect(result.size).to eq(1)
    expect(result.first['nazev_casti_obce']).to eq('CastA/CastB')
  end

  it 'does not deduplicate rows with different kod_ulice values' do
    rows = [
      make_row('kod_ulice' => '1', 'nazev_casti_obce' => 'CastA'),
      make_row('kod_ulice' => '2', 'nazev_casti_obce' => 'CastB')
    ]
    result = Ruian.udelej_pole_hashu(rows)
    expect(result.size).to eq(2)
  end

  it 'does not deduplicate rows where kod_ulice is blank/nil' do
    rows = [
      make_row('kod_ulice' => nil, 'nazev_casti_obce' => 'CastA'),
      make_row('kod_ulice' => nil, 'nazev_casti_obce' => 'CastB')
    ]
    result = Ruian.udelej_pole_hashu(rows)
    expect(result.size).to eq(2)
  end
end
