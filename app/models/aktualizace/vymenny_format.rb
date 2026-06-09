# frozen_string_literal: true

require 'net/http'
require 'nokogiri'

# Handles communication with the CUZK VFR (Vymenný Formát RUIAN) directory service.
# New endpoint (since ~2024): https://services.cuzk.gov.cz/vfr/
# Files are monthly full snapshots (TypDavky: Plna), no incremental diffs.
# rubocop:disable Style/ClassAndModuleChildren,Metrics/ClassLength
class Aktualizace::VymennyFormat
  BASE_URL = 'https://services.cuzk.gov.cz/vfr'

  # Patterns for files we care about:
  #   Per-municipality: YYYYMMDD_OB_<kod_obce>_UKSH.xml.zip  (e.g. 20260228_OB_500011_UKSH.xml.zip)
  #   State-level:      YYYYMMDD_ST_UKSH.xml.zip  /  YYYYMMDD_ST_UZSZ.xml.zip
  # ST_UADS uses a different XML root element and is not parseable by the current pipeline.
  RELEVANT_FILE_PATTERN = /\A\d{8}_(OB_\d+_UKSH|ST_UKSH|ST_UZSZ)\.xml\.zip\z/

  # Exponential backoff delays (seconds) for 429 / 5xx responses.
  # Sequence: 30s → 60s → 120s (max 3 retries, then raise).
  RETRY_DELAYS = [30, 60, 120].freeze

  def initialize
    @od_mesice = nil
  end

  # Sets the earliest month (Date) from which to collect file URLs.
  # Only the YYYYMM portion is used — the day is ignored.
  def od_data(datum)
    raise ArgumentError, 'parametr musi byt typu Date' unless datum.is_a?(Date)

    @od_mesice = datum.strftime('%Y%m')
  end

  # Returns an array of absolute URLs for all relevant zip files in monthly
  # directories >= @od_mesice. If @od_mesice is nil, only the latest month is returned.
  def vrat_seznam_linku
    mesice = dostupne_mesice

    mesice = if @od_mesice
               mesice.select { |m| m >= @od_mesice }
             else
               [mesice.last].compact
             end

    mesice.flat_map { |mesic| linky_pro_mesic(mesic) }
  end

  # Nejnovejsi YYYYMM adresar, ktery CUZK aktualne nabizi (nil kdyz zadny).
  # Pouziva watchdog k porovnani s nactenou verzi dat.
  def nejnovejsi_dostupny_mesic
    dostupne_mesice.last
  end

  # Downloads files from the given list of URLs into uloz_do directory.
  # Streams each file to disk (no full RAM load), skips already-downloaded files,
  # throttles requests by Nastaveni::Aktualizace::REQUEST_DELAY_SECONDS,
  # and retries on HTTP 429 / 5xx with exponential backoff.
  #
  # Parameters:
  #   uloz_do    – destination directory path (String, must end with '/')
  #   urls       – Array of URL strings to download
  #   zacinajici – optional filename prefix filter (e.g. "202602")
  #   delay      – seconds to sleep between requests (default from Nastaveni constant)
  #                pass 0 in tests to skip real sleep
  def self.stahni_soubory_seznam(uloz_do, urls, zacinajici: nil, # rubocop:disable Metrics/AbcSize
                                 delay: Nastaveni::Aktualizace::REQUEST_DELAY_SECONDS)
    celkem = urls.size
    urls.each_with_index do |url, index|
      uri = URI.parse(url.to_s)
      soubor = uri.path.split('/').last

      next if zacinajici && !soubor.start_with?(zacinajici)
      next if File.exist?(uloz_do + soubor)

      Rails.logger.info "[#{index + 1}/#{celkem}] downloading #{soubor}"

      stahni_jeden(uloz_do, url)

      sleep(delay) if delay.positive? && index < celkem - 1
    end
  end

  # Downloads a single file from url into uloz_do directory (streaming, no full RAM load).
  # Skips if the file already exists locally.
  # zacinajici: optional filename prefix filter (e.g. "202602" to restrict to one month).
  #
  # Kept for backward compatibility. For bulk downloads prefer stahni_soubory_seznam
  # which adds throttling and progress logging.
  def self.stahni_soubory(uloz_do, url, zacinajici = nil)
    uri = URI.parse(url.to_s)
    soubor = uri.path.split('/').last
    return if File.exist?(uloz_do + soubor)
    return if zacinajici && !soubor.start_with?(zacinajici)

    stahni_jeden(uloz_do, url)
  end

  private_class_method def self.stahni_jeden(uloz_do, url, _zacinajici = nil) # rubocop:disable Metrics/MethodLength,Metrics/AbcSize
    uri = URI.parse(url.to_s)
    soubor = uri.path.split('/').last

    resp = http_get_with_retry(uri)

    # Follow one level of redirect (CUZK occasionally redirects).
    if resp.is_a?(Net::HTTPRedirection)
      stahni_jeden(uloz_do, resp['location'])
      return
    end

    File.open(uloz_do + soubor, 'wb') do |f|
      # Re-issue the request in streaming mode for large files.
      Net::HTTP.start(uri.host, use_ssl: uri.scheme == 'https') do |http|
        http.request_get(uri.path) { |stream| stream.read_body { |chunk| f.write(chunk) } }
      end
    rescue StandardError => e
      File.delete(uloz_do + soubor) if File.exist?(uloz_do + soubor)
      raise e
    end
  end

  # Issues a GET with exponential backoff on 429 and 5xx responses.
  # On 4xx (except 429): raises immediately — permanent client-side error.
  # On 429 / 5xx: retries up to RETRY_DELAYS.size times, then raises.
  # rubocop:disable Metrics/MethodLength
  private_class_method def self.http_get_with_retry(uri)
    attempt = 0
    loop do
      resp = begin
        Net::HTTP.start(uri.host, use_ssl: uri.scheme == 'https',
                        open_timeout: 30, read_timeout: 120) do |http|
          http.request_get(uri.path)
        end
      rescue Net::HTTPRetriableError, Net::HTTPFatalError,
             Net::OpenTimeout, Net::ReadTimeout, Errno::ECONNRESET,
             Errno::ECONNREFUSED, Errno::EHOSTUNREACH, SocketError => e
        raise_or_retry(e.class.name, uri, attempt)
        attempt += 1
        next
      end

      if resp.is_a?(Net::HTTPTooManyRequests) || resp.is_a?(Net::HTTPServerError)
        raise_or_retry(resp.code, uri, attempt)
        attempt += 1
        next
      end

      return resp
    end
  end
  # rubocop:enable Metrics/MethodLength

  private_class_method def self.raise_or_retry(code, uri, attempt)
    delay = RETRY_DELAYS[attempt]
    raise "HTTP #{code} pri stahovani #{uri} — max retry dosazeno (#{RETRY_DELAYS.size} pokusu)" if delay.nil?

    Rails.logger.warn "[retry #{attempt + 1}/#{RETRY_DELAYS.size}] HTTP #{code} — cekam #{delay}s (#{uri.path})"
    sleep(delay)
  end

  private

  # Fetches the root VFR listing and returns sorted list of YYYYMM directory names.
  def dostupne_mesice
    html = http_get("#{BASE_URL}/")
    doc = Nokogiri::HTML(html)
    doc.css('a[href]')
       .map { |a| a['href'].delete_prefix('/vfr/').delete_suffix('/') }
       .select { |h| h.match?(/\A\d{6}\z/) }
       .sort
  end

  # Fetches directory listing for a given YYYYMM and returns absolute URLs
  # for files matching RELEVANT_FILE_PATTERN.
  def linky_pro_mesic(mesic)
    html = http_get("#{BASE_URL}/#{mesic}/")
    doc = Nokogiri::HTML(html)
    doc.css('a[href]')
       .map { |a| a['href'] }
       .select { |href| File.basename(href).match?(RELEVANT_FILE_PATTERN) }
       .map { |href| absolutni_url(href, mesic) }
  end

  # Resolves relative or absolute href to a full URL under BASE_URL.
  def absolutni_url(href, mesic)
    if href.start_with?('http')
      href
    elsif href.start_with?('/')
      "https://services.cuzk.gov.cz#{href}"
    else
      "#{BASE_URL}/#{mesic}/#{href}"
    end
  end

  # Simple HTTP GET returning body as string. Raises on non-200.
  def http_get(url)
    uri = URI.parse(url)
    Net::HTTP.start(uri.host, use_ssl: true) do |http|
      resp = http.get(uri.request_uri)
      raise "HTTP #{resp.code} pri stahovani #{url}" unless resp.is_a?(Net::HTTPSuccess)

      resp.body
    end
  end
end
# rubocop:enable Style/ClassAndModuleChildren,Metrics/ClassLength
