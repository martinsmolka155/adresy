# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Aktualizace#spust_dotazy', type: :model do
  subject(:aktualizace) { Aktualizace.new(disable_log: false) }

  let(:conn) { instance_double(ActiveRecord::Base.connection.class) }

  before do
    allow(ActiveRecord::Base).to receive(:connection).and_return(conn)
    allow(conn).to receive(:execute)
  end

  def make_row(table, columns, values)
    { table: table, columns: columns, quoted_values: values }
  end

  context 'with no queries' do
    it 'executes nothing' do
      aktualizace.instance_variable_set(:@queries, { deletes: [], inserts: [] })
      aktualizace.send(:spust_dotazy)
      expect(conn).not_to have_received(:execute)
    end
  end

  context 'with DELETE statements' do
    it 'executes each delete SQL string once' do
      aktualizace.instance_variable_set(:@queries, {
                                          deletes: ['DELETE FROM `rn_adresni_misto` WHERE `kod` = 1',
                                                    'DELETE FROM `rn_ulice` WHERE `kod` = 2'],
                                          inserts: []
                                        })
      aktualizace.send(:spust_dotazy)
      expect(conn).to have_received(:execute).with(/DELETE FROM `rn_adresni_misto`/).once
      expect(conn).to have_received(:execute).with(/DELETE FROM `rn_ulice`/).once
    end
  end

  context 'with insert rows for a single table' do
    it 'groups rows into a single REPLACE INTO batch' do
      rows = 3.times.map { |i| make_row('rn_adresni_misto', %w[kod adrp_psc], [(i + 1).to_s, "'12000'"]) }
      aktualizace.instance_variable_set(:@queries, { deletes: [], inserts: rows })
      aktualizace.send(:spust_dotazy)

      expect(conn).to have_received(:execute).once do |sql|
        expect(sql).to start_with('REPLACE INTO `rn_adresni_misto`')
        # One column list tuple + three value tuples = 4 opening parens total
        expect(sql.scan('(').size).to eq(4)
      end
    end
  end

  context 'with insert rows for multiple tables' do
    it 'issues one REPLACE INTO per table' do
      rows_am = 2.times.map { |i| make_row('rn_adresni_misto', ['kod'], [i.to_s]) }
      rows_ul = [make_row('rn_ulice', ['kod'], ['0'])]
      aktualizace.instance_variable_set(:@queries, { deletes: [], inserts: rows_am + rows_ul })
      aktualizace.send(:spust_dotazy)

      expect(conn).to have_received(:execute).with(/REPLACE INTO `rn_adresni_misto`/).once
      expect(conn).to have_received(:execute).with(/REPLACE INTO `rn_ulice`/).once
    end
  end

  context 'with more rows than INSERT_BATCH_SIZE' do
    it 'splits into multiple batches' do
      batch_size = Aktualizace::INSERT_BATCH_SIZE
      row_count = batch_size + 1
      rows = row_count.times.map { |i| make_row('rn_adresni_misto', ['kod'], [i.to_s]) }
      aktualizace.instance_variable_set(:@queries, { deletes: [], inserts: rows })
      aktualizace.send(:spust_dotazy)

      # Expect exactly 2 REPLACE INTO calls (one full batch, one remainder)
      expect(conn).to have_received(:execute).with(/REPLACE INTO `rn_adresni_misto`/).exactly(2).times
    end
  end

  context 'with zanikle prvky (DELETE SQL strings inside inserts array)' do
    it 'executes inline DELETE strings from inserts before batched inserts' do
      delete_sql = 'DELETE FROM `rn_adresni_misto` WHERE `kod` = 99'
      normal_row = make_row('rn_ulice', ['kod'], ['1'])
      aktualizace.instance_variable_set(:@queries, { deletes: [], inserts: [delete_sql, normal_row] })
      aktualizace.send(:spust_dotazy)

      expect(conn).to have_received(:execute).with(delete_sql).once
      expect(conn).to have_received(:execute).with(/REPLACE INTO `rn_ulice`/).once
    end
  end
end

RSpec.describe 'Aktualizace#over_verzi_a_typ', type: :model do
  # Build a minimal Aktualizace instance and inject a fake @hlavicka double.
  subject(:aktualizace) { Aktualizace.new(disable_log: false) }

  def fake_hlavicka(typ_souboru:, typ_davky: 'Plna', typ_zaznamu: 'Platne', transakce_od: 0)
    instance_double(
      Typ::Hlavicka,
      typ_souboru: typ_souboru,
      typ_davky: typ_davky,
      typ_zaznamu: typ_zaznamu,
      transakce_od: transakce_od
    )
  end

  before do
    # Ensure no real DB query fires during these unit tests.
    allow(Typ::Hlavicka).to receive(:order).and_return(double(first: nil))
  end

  # ── New UKSH types (full snapshots) ────────────────────────────────────────

  describe 'OB_UKSH full snapshot (new endpoint)' do
    before do
      aktualizace.instance_variable_set(:@hlavicka, fake_hlavicka(typ_souboru: 'OB_UKSH'))
    end

    it 'returns true when DB is empty' do
      expect(aktualizace.send(:over_verzi_a_typ)).to be true
    end

    it 'returns true even when previous records exist (no continuity check for UKSH)' do
      posledni = instance_double(Typ::Hlavicka, trans_do: double(id: 999), verze_vfr: '3.1',
                                                typ_davky: 'Plna', nynejsi_soubor: 'old.xml.zip')
      allow(Typ::Hlavicka).to receive(:order).and_return(double(first: posledni))
      expect(aktualizace.send(:over_verzi_a_typ)).to be true
    end

    it 'raises when typ_davky is not Plna' do
      aktualizace.instance_variable_set(
        :@hlavicka,
        fake_hlavicka(typ_souboru: 'OB_UKSH', typ_davky: 'Prirustek')
      )
      expect { aktualizace.send(:over_verzi_a_typ) }.to raise_error(/typ_davky Plna/)
    end
  end

  describe 'ST_UKSH full snapshot (new endpoint)' do
    before do
      aktualizace.instance_variable_set(:@hlavicka, fake_hlavicka(typ_souboru: 'ST_UKSH'))
    end

    it 'returns true for a valid ST_UKSH file' do
      expect(aktualizace.send(:over_verzi_a_typ)).to be true
    end
  end

  # ── Unknown typ_souboru ───────────────────────────────────────────────────

  describe 'unknown typ_souboru' do
    it 'raises with the unsupported type name in the message' do
      aktualizace.instance_variable_set(
        :@hlavicka,
        fake_hlavicka(typ_souboru: 'XX_UNKNOWN')
      )
      expect { aktualizace.send(:over_verzi_a_typ) }
        .to raise_error(/XX_UNKNOWN/)
    end
  end

  # ── typ_zaznamu guard ─────────────────────────────────────────────────────

  describe 'non-Platne typ_zaznamu' do
    it 'raises for Historicke records' do
      aktualizace.instance_variable_set(
        :@hlavicka,
        fake_hlavicka(typ_souboru: 'OB_UKSH', typ_zaznamu: 'Historicke')
      )
      expect { aktualizace.send(:over_verzi_a_typ) }.to raise_error(/typ zaznamu/)
    end
  end

  # ── Legacy OB_UZSZ / ST_UZSZ path (unchanged behaviour) ─────────────────

  describe 'OB_UZSZ (legacy, DB empty)' do
    before do
      aktualizace.instance_variable_set(:@hlavicka, fake_hlavicka(typ_souboru: 'OB_UZSZ'))
    end

    it 'returns true for Plna davka from transaction 0' do
      expect(aktualizace.send(:over_verzi_a_typ)).to be true
    end
  end

  describe 'ST_UZSZ (legacy, DB empty)' do
    before do
      aktualizace.instance_variable_set(:@hlavicka, fake_hlavicka(typ_souboru: 'ST_UZSZ'))
    end

    it 'returns true for Plna davka' do
      expect(aktualizace.send(:over_verzi_a_typ)).to be true
    end
  end
end
