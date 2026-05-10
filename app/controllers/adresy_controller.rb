class AdresyController < ApplicationController # :nodoc:
  def index
    # Quick search (section 1) submits testovaci_adresa[kod]
    # Precise search (section 2) submits testovaci_adresa_presne[kod]
    kod = params.dig(:testovaci_adresa, :kod)
    kod = params.dig(:testovaci_adresa_presne, :kod) if kod.blank?

    if kod.blank? || kod.to_i <= 0
      @testovaci_adresa = nil
    else
      @testovaci_adresa = Adresa.pro_kod(kod)
      logger.debug(@testovaci_adresa)
    end
  end

  # def show
  #  zpracuj_show(Adresa, params)
  # end

  # zobrazi adresu podle predaneho kodu
  # /adresy/23259396.xml
  # pokud je kod = -1 , pak se ocekava, ze jsou predany textove atributy k hledani v DB
  # /adresy/-1?adresa[kraj]=kraj_str&adresa[okres]=okres_str&adresa[obec]=obec_str&adresa[cast_obce]=cast_obce_str&adresa[ulice]=ulice_str&adresa[cislo_popisne]=cislo_popisne_str&adresa[cislo_orientacni]=cislo_orientacni_str&adresa[cislo_evidencni]=cislo_evidencni_str&adresa[psc]=psc_str
  # pokud je pridan parametr vsechny_kody=1 , pak se vraci adresa nejen s kodem adresy, ale i ulice, obce a casti obce
  # /adresy/23259396.json?vsechny_kody=1
  def show
    # pouziti pro byvale metody
    #-- kod_s_adresou_podle_adresy(kraj, okres, obec, cast_obce, ulice, cislo_popisne, cislo_orientacni, cislo_evidencni, psc)
    #-- plna_adresa_podle_kodu(kod)
    params[:adresa].reject! { |_k, v| v.blank? } if params[:adresa].present?
    if params[:id].to_i == -1
      if params[:adresa].blank? # || params[:adresa][:ulice].blank?
        @adresa = Adresa.new
        @adresa.errors << 'Nejsou předané žádné parametry adresa[xxx]=yyy' # , vždy musí být alespoň adresa[:ulice] "
      else
        @adresa = Adresa.pro_data_hash(params[:adresa])
        @adresa = Adresa.new if @adresa.nil?
      end
    else
      #      @adresa=((params[:vsechny_kody].to_i == 1) ? Adresa.se_vsemi_kody_pro_kod(params[:id]) : Adresa.pro_kod(params[:id]))
      @adresa = Adresa.se_vsemi_kody_pro_kod(params[:id])
      @adresa = Adresa.new if @adresa.nil?
      @adresa.kod_adresy = -2 if ZrusenyPrvek.typ_am.id_prvku(params[:id]).exists?
    end

    respond_to do |format|
      if @adresa.errors.blank?
        format.html {}
        format.xml {} # rendruje show.xml  { render xml: @adresa }
        format.json { render json: { 'adresa' => @adresa } }
      else
        flash[:error] = @adresa.errors.join("\n")
        format.html {}
        format.xml { render 'show', status: :unprocessable_entity } # rendruje show.xml  { render xml: @adresa }
        format.json { render json: { 'errors' => @adresa.errors }, status: :unprocessable_entity }

      end
    end
  end

  def autocompleter_test
    kod2 = nil
    kod2 = params[:testovaci_adresa][:kod] unless params[:testovaci_adresa].blank?
    # kod2 = 23306050 if kod2.blank?
    if kod2.blank? || kod2.to_i <= 0
      @testovaci_adresa = nil
    else
      @testovaci_adresa = Adresa.pro_kod(kod2)
      logger.debug(@testovaci_adresa)
    end

    # parcela pro naseptavac
    id_parcely = nil
    id_parcely = params[:testovaci_parcela][:kod] unless params[:testovaci_parcela].blank?
    id_parcely = 74_698_508 if id_parcely.blank?
    if id_parcely.blank? || id_parcely.to_i <= 0
      @testovaci_parcela = nil
    else
      @testovaci_parcela = Parcela.find(id_parcely)
      logger.debug(@testovaci_adresa)
    end
  end

  def vyhledavani
    q = params[:q].to_s.strip
    results = q.length >= 2 ? Adresa.vyhledej(q) : []
    render json: results
  end

  def prompter; end

  def autocompleter # :nodoc:
    field = params[:typ_volani]
    field = params[:type] unless params[:type].blank?
    value = params[:value]
    size = params[:pocet_vysledku]
    dependence = params[:predchozi_id]

    begin
      vysledky = if params[:field].blank?
                   Adresa.new.autocompleter(field, value, dependence, size)
                 else
                   Adresa.new.autocompleter(field, value, dependence)
                 end
      vysledky = [] if Adresa.vblank?(vysledky)

      respond_to do |format|
        format.xml  { render xml: vysledky }
        format.json { render json: vysledky }
        format.any  { render json: vysledky }
      end
    rescue StandardError => e
      Rails.logger.error("autocompleter error: #{e.class}: #{e.message}")
      head :not_acceptable
    end
  end

  def ukaz_na_mape
    redirect_to "https://mapy.cz/?z=14&q=#{CGI.escape(params[:adresa].to_s)}", status: 301, allow_other_host: true
    return
    @na_seznam = true # redirect mapy.cz
    @adresa = params[:adresa].to_s
    render layout: nil
  end

  def ukaz_na_nasi_mape
    @na_seznam = false
    @adresa = params[:adresa].to_s
    render template: 'adresy/ukaz_na_mape', layout: nil
  end
end
