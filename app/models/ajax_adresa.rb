require "net/http"
require "uri"
require "cgi"

# Lightweight HTTP client for the legacy adresy ajax web service.
# Replaces the deprecated ActiveResource::Base inheritance.
class AjaxAdresa
  WEB_SERVICE_HOST = ENV.fetch("AJAX_ADRESY_HOST", "localhost")
  WEB_SERVICE_PORT = ENV.fetch("AJAX_ADRESY_PORT", "3004").to_i

  class HttpError < StandardError; end

  def self.get_xml_from_web_service(url)
    Net::HTTP.start(WEB_SERVICE_HOST, WEB_SERVICE_PORT) do |http|
      resp = http.get(url)
      case resp.code
      when "200" then resp.body
      when "404" then nil
      else
        raise HttpError, "HTTP #{resp.code} from #{WEB_SERVICE_HOST}:#{WEB_SERVICE_PORT}#{url}: #{resp.message}"
      end
    end
  end

  def self.plna_adresa_podle_kodu(kod)
    request_get("plna_adresa_podle_kodu", [kod])
  end

  def self.kod_podle_adresy(kraj, okres, obec, cast_obce, ulice, cislo_popisne, cislo_orientacni, cislo_evidencni, psc)
    request_get("kod_podle_adresy", [kraj, okres, obec, cast_obce, ulice, cislo_popisne, cislo_orientacni, cislo_evidencni, psc])
  end

  def self.kod_s_adresou_podle_adresy(kraj, okres, obec, cast_obce, ulice, cislo_popisne, cislo_orientacni, cislo_evidencni, psc)
    request_get("kod_s_adresou_podle_adresy", [kraj, okres, obec, cast_obce, ulice, cislo_popisne, cislo_orientacni, cislo_evidencni, psc])
  end

  def self.request_get(action, args)
    query = args.each_with_index.map { |v, i| "#{i}=#{CGI.escape(v.to_s)}" }.join("&")
    path = "/adresy/#{action}.xml?#{query}"
    get_xml_from_web_service(path)
  end
end
