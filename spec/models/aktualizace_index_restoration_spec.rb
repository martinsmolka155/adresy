# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Aktualizace#zpracuj index restoration', type: :model do
  subject(:aktualizace) { Aktualizace.new(disable_log: true) }

  it 're-raises the error and still restores indexes (ensure) when a file fails' do
    allow(Index).to receive(:down)
    allow(Index).to receive(:up)
    allow(Nastaveni::Aktualizace).to receive(:dir).and_return('/tmp/aktualizace-test/')
    allow(Dir).to receive(:glob).and_return(['/tmp/aktualizace-test/x.xml'])
    allow(aktualizace).to receive(:zpracuj_soubor).and_raise(StandardError, 'boom')

    expect { aktualizace.zpracuj }.to raise_error(StandardError, 'boom')
    expect(Index).to have_received(:up)
  end
end
