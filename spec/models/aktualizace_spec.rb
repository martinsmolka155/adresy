# frozen_string_literal: true

require 'rails_helper'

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
