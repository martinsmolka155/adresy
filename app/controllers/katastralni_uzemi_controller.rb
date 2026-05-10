class KatastralniUzemiController < ApplicationController
  def index
    respond_to do |format|
      format.html do
        # Simple listing for browser access — suggestor params are not required here.
        @katastralni_uzemi = KatastralniUzemi.limit(50)
      end

      format.xml  { naseptavac_response }
      format.json { naseptavac_response }
    end
  end

  def validator
    nazev, cislo = params.require(:katastralni_uzemi).permit(:nazev, :cislo).values_at(:nazev, :cislo)
    vysledky = KatastralniUzemi.presne_podle_kodu(cislo).presne_podle_nazvu(nazev).limit(1)

    if vysledky.present? && (nazev.present? || cislo.present?)
      head :im_used
    else
      head :not_found
    end
  end

  private

  # Shared suggestor logic for XML/JSON callers — requires katastralni_uzemi params.
  # Called from within a respond_to block, so we render directly without nesting another respond_to.
  def naseptavac_response
    nazev, cislo = params.require(:katastralni_uzemi).permit(:nazev, :cislo).values_at(:nazev, :cislo)
    vysledky = KatastralniUzemi.podle_kodu(cislo).podle_nazvu(nazev).limit(50)

    if vysledky.blank? || (nazev.blank? && cislo.blank?)
      render request.format.to_sym => []
    else
      render request.format.to_sym => vysledky
    end
  rescue StandardError => e
    render request.format.to_sym => { error: e.message }, status: :internal_server_error
  end
end
