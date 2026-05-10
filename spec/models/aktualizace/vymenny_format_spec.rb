# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Aktualizace::VymennyFormat', type: :model do
  subject(:vf) { Aktualizace::VymennyFormat.new }

  # ── helpers ───────────────────────────────────────────────────────────────

  def stub_root_listing(months)
    rows = months.map do |m|
      "<tr><td>&lt;directory&gt;</td><td><a href=\"/vfr/#{m}\">#{m}</a></td></tr>"
    end.join("\n")

    <<~HTML
      <html><body>
      <h1>Directory listing [/vfr/]</h1>
      <table>#{rows}</table>
      </body></html>
    HTML
  end

  def stub_month_listing(mesic, filenames)
    rows = filenames.map do |f|
      "<tr><td>123</td><td><a href=\"#{f}\">#{f}</a></td></tr>"
    end.join("\n")

    <<~HTML
      <html><body>
      <h1>Directory listing [/vfr/#{mesic}/]</h1>
      <table>#{rows}</table>
      </body></html>
    HTML
  end

  # ── vrat_seznam_linku ─────────────────────────────────────────────────────

  describe '#vrat_seznam_linku' do
    let(:root_html)    { stub_root_listing(%w[202501 202502 202503]) }
    let(:jan_files)    { %w[20250131_ST_UKSH.xml.zip 20250131_OB_500011_UKSH.xml.zip 20250131_ST_UADS.xml.zip] }
    let(:feb_files)    { %w[20250228_ST_UKSH.xml.zip 20250228_OB_500011_UKSH.xml.zip] }
    let(:mar_files)    { %w[20250331_ST_UKSH.xml.zip 20250331_OB_500011_UKSH.xml.zip] }

    before do
      # Stub the private http_get method to avoid real network calls.
      allow(vf).to receive(:http_get).with('https://services.cuzk.gov.cz/vfr/').and_return(root_html)
      allow(vf).to receive(:http_get).with('https://services.cuzk.gov.cz/vfr/202501/').and_return(stub_month_listing(
                                                                                                    '202501', jan_files
                                                                                                  ))
      allow(vf).to receive(:http_get).with('https://services.cuzk.gov.cz/vfr/202502/').and_return(stub_month_listing(
                                                                                                    '202502', feb_files
                                                                                                  ))
      allow(vf).to receive(:http_get).with('https://services.cuzk.gov.cz/vfr/202503/').and_return(stub_month_listing(
                                                                                                    '202503', mar_files
                                                                                                  ))
    end

    context 'without od_data set' do
      it 'returns only files from the latest available month' do
        urls = vf.vrat_seznam_linku
        expect(urls).to all(include('202503'))
        expect(urls).not_to include(match(/202501|202502/))
      end

      it 'excludes ST_UADS files (different XML root, not parseable)' do
        urls = vf.vrat_seznam_linku
        expect(urls).not_to include(match(/ST_UADS/))
      end

      it 'includes both ST_UKSH and OB_*_UKSH files' do
        urls = vf.vrat_seznam_linku
        # OB files have a municipality code in the name: OB_500011_UKSH
        expect(urls.any? { |u| u.include?('ST_UKSH') }).to be true
        expect(urls.any? { |u| u.match?(/OB_\d+_UKSH/) }).to be true
      end

      it 'returns absolute URLs' do
        vf.vrat_seznam_linku.each do |url|
          expect(url).to start_with('https://services.cuzk.gov.cz/vfr/')
        end
      end
    end

    context 'with od_data set to February 2025' do
      before { vf.od_data(Date.new(2025, 2, 1)) }

      it 'returns files from 202502 and 202503 only' do
        urls = vf.vrat_seznam_linku
        months_in_urls = urls.map { |u| u.match(%r{/vfr/(\d{6})/})&.captures&.first }.compact.uniq.sort
        expect(months_in_urls).to match_array(%w[202502 202503])
      end

      it 'does not include 202501 files' do
        urls = vf.vrat_seznam_linku
        expect(urls).not_to include(match(/202501/))
      end
    end
  end

  # ── od_data validation ────────────────────────────────────────────────────

  describe '#od_data' do
    it 'raises ArgumentError for non-Date input' do
      expect { vf.od_data('2025-01-01') }.to raise_error(ArgumentError, /Date/)
    end

    it 'accepts a Date object without raising' do
      expect { vf.od_data(Date.today) }.not_to raise_error
    end
  end

  # ── RELEVANT_FILE_PATTERN ─────────────────────────────────────────────────

  describe 'RELEVANT_FILE_PATTERN' do
    subject(:pattern) { Aktualizace::VymennyFormat::RELEVANT_FILE_PATTERN }

    it 'matches OB_UKSH files (with municipality code in filename)' do
      expect('20260228_OB_500011_UKSH.xml.zip').to match(pattern)
    end

    it 'matches OB_UKSH files with different municipality codes' do
      expect('20260228_OB_554782_UKSH.xml.zip').to match(pattern)
    end

    it 'matches ST_UKSH files' do
      expect('20260228_ST_UKSH.xml.zip').to match(pattern)
    end

    it 'matches ST_UZSZ files' do
      expect('20260228_ST_UZSZ.xml.zip').to match(pattern)
    end

    it 'does not match ST_UUUS multi-part files' do
      expect('20260228_ST_UUUS_1.xml.zip').not_to match(pattern)
    end

    it 'does not match ST_UADS files' do
      expect('20260203_ST_UADS.xml.zip').not_to match(pattern)
    end

    it 'does not match ST_UCIS files' do
      expect('20260203_ST_UCIS.xml.zip').not_to match(pattern)
    end
  end

  # ── stahni_soubory_seznam — throttle ─────────────────────────────────────

  describe '.stahni_soubory_seznam' do
    let(:url1) { 'https://services.cuzk.gov.cz/vfr/202602/20260228_OB_500011_UKSH.xml.zip' }
    let(:url2) { 'https://services.cuzk.gov.cz/vfr/202602/20260228_OB_500012_UKSH.xml.zip' }
    let(:urls) { [url1, url2] }

    before do
      # Prevent actual HTTP and filesystem operations.
      allow(Aktualizace::VymennyFormat).to receive(:stahni_jeden)
      allow(File).to receive(:exist?).and_return(false)
    end

    it 'calls sleep between requests when delay > 0' do
      allow(Aktualizace::VymennyFormat).to receive(:sleep)

      Aktualizace::VymennyFormat.stahni_soubory_seznam('/tmp/', urls, delay: 1)

      # Sleep is called once: between request 1 and 2, not after the last one.
      expect(Aktualizace::VymennyFormat).to have_received(:sleep).with(1).once
    end

    it 'does not call sleep when delay is 0 (test mode)' do
      allow(Aktualizace::VymennyFormat).to receive(:sleep)

      Aktualizace::VymennyFormat.stahni_soubory_seznam('/tmp/', urls, delay: 0)

      expect(Aktualizace::VymennyFormat).not_to have_received(:sleep)
    end

    it 'skips files that already exist on disk' do
      allow(File).to receive(:exist?).with('/tmp/20260228_OB_500011_UKSH.xml.zip').and_return(true)
      allow(File).to receive(:exist?).with('/tmp/20260228_OB_500012_UKSH.xml.zip').and_return(false)

      Aktualizace::VymennyFormat.stahni_soubory_seznam('/tmp/', urls, delay: 0)

      expect(Aktualizace::VymennyFormat).to have_received(:stahni_jeden).once
    end

    it 'filters by zacinajici prefix' do
      url3 = 'https://services.cuzk.gov.cz/vfr/202601/20260131_OB_500011_UKSH.xml.zip'

      Aktualizace::VymennyFormat.stahni_soubory_seznam('/tmp/', [url1, url3], zacinajici: '202602', delay: 0)

      expect(Aktualizace::VymennyFormat).to have_received(:stahni_jeden).once
    end

    it 'logs progress for each downloaded file' do
      allow(Rails.logger).to receive(:info)

      Aktualizace::VymennyFormat.stahni_soubory_seznam('/tmp/', urls, delay: 0)

      expect(Rails.logger).to have_received(:info).with(match(/\[1\/2\] downloading 20260228_OB_500011/))
      expect(Rails.logger).to have_received(:info).with(match(/\[2\/2\] downloading 20260228_OB_500012/))
    end
  end

  # ── http_get_with_retry — 429 / 5xx backoff ───────────────────────────────

  describe '.http_get_with_retry (via .stahni_soubory)' do
    let(:url) { 'https://services.cuzk.gov.cz/vfr/202602/20260228_OB_500011_UKSH.xml.zip' }
    let(:uri) { URI.parse(url) }

    before do
      # Prevent actual filesystem writes.
      allow(File).to receive(:exist?).and_return(false)
      allow(File).to receive(:open)
    end

    def http_response(klass, code)
      resp = instance_double(klass, code: code)
      allow(resp).to receive(:is_a?).and_return(false)
      allow(resp).to receive(:is_a?).with(klass).and_return(true)
      allow(resp).to receive(:is_a?).with(Net::HTTPRedirection).and_return(false)
      allow(resp).to receive(:is_a?).with(Net::HTTPSuccess).and_return(false)
      allow(resp).to receive(:is_a?).with(Net::HTTPTooManyRequests).and_return(klass == Net::HTTPTooManyRequests)
      allow(resp).to receive(:is_a?).with(Net::HTTPServerError).and_return(klass == Net::HTTPServerError)
      resp
    end

    it 'retries on HTTP 429 and eventually raises after max retries' do
      too_many = http_response(Net::HTTPTooManyRequests, '429')

      http = instance_double(Net::HTTP)
      allow(Net::HTTP).to receive(:start).and_yield(http)
      allow(http).to receive(:request_get).and_return(too_many)
      # Suppress actual sleep in retry path.
      allow(Aktualizace::VymennyFormat).to receive(:sleep)

      expect do
        Aktualizace::VymennyFormat.stahni_soubory('/tmp/', url)
      end.to raise_error(/max retry dosazeno/)
    end

    it 'retries the correct number of times (RETRY_DELAYS.size) before raising' do
      too_many = http_response(Net::HTTPTooManyRequests, '429')

      http = instance_double(Net::HTTP)
      allow(Net::HTTP).to receive(:start).and_yield(http)
      allow(http).to receive(:request_get).and_return(too_many)
      allow(Aktualizace::VymennyFormat).to receive(:sleep)

      expect do
        Aktualizace::VymennyFormat.stahni_soubory('/tmp/', url)
      end.to raise_error(RuntimeError)

      retry_count = Aktualizace::VymennyFormat::RETRY_DELAYS.size
      expect(Aktualizace::VymennyFormat).to have_received(:sleep).exactly(retry_count).times
    end

    it 'sleeps with exponential backoff delays on 429' do
      too_many = http_response(Net::HTTPTooManyRequests, '429')

      http = instance_double(Net::HTTP)
      allow(Net::HTTP).to receive(:start).and_yield(http)
      allow(http).to receive(:request_get).and_return(too_many)
      sleep_calls = []
      allow(Aktualizace::VymennyFormat).to receive(:sleep) { |n| sleep_calls << n }

      expect { Aktualizace::VymennyFormat.stahni_soubory('/tmp/', url) }.to raise_error(RuntimeError)

      expect(sleep_calls).to eq(Aktualizace::VymennyFormat::RETRY_DELAYS)
    end

    it 'does not retry on 404 (permanent client error)' do
      not_found = http_response(Net::HTTPNotFound, '404')
      allow(not_found).to receive(:is_a?).with(Net::HTTPSuccess).and_return(false)

      http = instance_double(Net::HTTP)
      allow(Net::HTTP).to receive(:start).and_yield(http)
      allow(http).to receive(:request_get).and_return(not_found)
      allow(Aktualizace::VymennyFormat).to receive(:sleep)

      # 404 is not retriable — stahni_jeden proceeds without retry;
      # File.open stub catches before write error, so we just verify no sleep.
      allow(File).to receive(:open).and_raise(StandardError, 'test stop')

      expect { Aktualizace::VymennyFormat.stahni_soubory('/tmp/', url) }.to raise_error(StandardError, 'test stop')
      expect(Aktualizace::VymennyFormat).not_to have_received(:sleep)
    end
  end
end
