class ParcelyController < ApplicationController
  def show
    begin
      @parcela = Parcela.find(params[:id])
    rescue ActiveRecord::RecordNotFound
      @errors = { 'error' => 'Parcela nebyla nalezena.' }
    end

    # if params[:id].to_i == -1
    #   if params[:parcela].blank?
    #     @parcela.errors << "Nejsou předané parametry parcela[xxx]=yyy"
    #   else
    #     #@parcela = Adresa.pro_data_hash(params[:adresa])
    #     #@parcela = Adresa.new if @adresa.nil?
    #   end
    # else
    #   #@adresa = ((params[:vsechny_kody].to_i == 1) ? Adresa.se_vsemi_kody_pro_kod(params[:id]) : Adresa.pro_kod(params[:id]))
    #   #@adresa = Adresa.new if @adresa.nil?
    # end

    respond_to do |format|
      if @errors.blank?
        format.html { head :ok }
        format.xml { render xml: @parcela }
        format.json { render json: { 'parcela' => @parcela } }
      else
        # flash[:error] = @parcela.errors.join("\n")
        format.html { head :not_acceptable }
        format.xml  { render xml:  { 'parcela' => @errors }, status: :not_found }
        format.json { render json: { 'parcela' => @errors }, status: :not_found }
      end
    end
  end

  # def autocom_test
  #  kod2 = nil
  #  kod2 = params[:testovaci_parcela][:kod] unless params[:testovaci_parcela].blank?
  #  kod2 = 74701508 if kod2.blank?
  #  if kod2.blank? || kod2.to_i <= 0
  #    @testovaci_parcela = nil
  #  else
  #    @testovaci_parcela = Parcela.find(kod2)
  #    logger.debug(@testovaci_parcela)
  #  end
  # end

  def naseptavac # :nodoc:
    field = params[:typ_volani]
    field = params[:type] unless params[:type].blank?
    value = params[:value]
    size = params[:pocet_vysledku]
    dependence = params[:predchozi_id]

    respond_to do |format|
      vysledky = if params[:field].blank?
                   Parcela.new.autocompleter(field, value, dependence, size)
                 else
                   Parcela.new.autocompleter(field, value, dependence)
                 end

      if Adresa.vblank?(vysledky)
        # Hash[:error => '404 Not Found'].to_xml(:root => 'errors'), :status => :not_found}
        format.xml  do
          render xml: []
        end
        # Hash[:error => '404 Not Found'].to_xml(:root => 'errors'), :status => :not_found}
        format.json do
          render json: []
        end
      else
        format.xml  { render xml: vysledky }
        format.json { render json: vysledky }
      end
    rescue StandardError => e
      format.xml do
        render xml: Hash[error: e.message].to_xml(root: 'errors'), status: :internal_server_error
      end
      format.json do
        render json: Hash[error: e.message].to_xml(root: 'errors'), status: :internal_server_error
      end
      # Emailer.odesli_email(ex)
    end
  end

  def validator
    katastralni_uzemi, parcela = params.require(:parcela).permit(:katastralni_uzemi, :parcela).values_at(
      :katastralni_uzemi, :parcela
    )

    if Parcela.validace(katastralni_uzemi, parcela).present?
      head :im_used
    else
      head :not_found
    end
  end

  # rubocop:disable Metrics/AbcSize, Metrics/CyclomaticComplexity, Metrics/MethodLength, Metrics/PerceivedComplexity
  def index
    respond_to do |format|
      # HTML: web form — resolve by testovaci_parcela[kod] (RUIAN autocompleter id)
      format.html do
        id_parcely = params[:testovaci_parcela].present? ? params[:testovaci_parcela][:kod] : nil
        if id_parcely.blank? || id_parcely.to_i <= 0
          @testovaci_parcela = nil
        else
          @testovaci_parcela = Parcela.find(id_parcely)
          logger.debug(@testovaci_parcela)
        end
        render :index
      end

      # JSON/XML: legacy search API — filter by katastralni_uzemi + parcela number
      format.json do
        vysledky = search_parcely_by_params
        render json: (vysledky.present? ? vysledky : [])
      end

      format.xml do
        vysledky = search_parcely_by_params
        render xml: (vysledky.present? ? vysledky.map(&:attributes) : [])
      end

      format.any { render plain: 'nenalezeno' }
    end
  rescue StandardError => e
    respond_to do |format|
      format.html { render :index }
      format.xml  { render xml: Hash[error: e.message].to_xml(root: 'errors'), status: :internal_server_error }
      format.json { render json: Hash[error: e.message], status: :internal_server_error }
      format.any  {}
    end
  end
  # rubocop:enable Metrics/AbcSize, Metrics/CyclomaticComplexity, Metrics/MethodLength, Metrics/PerceivedComplexity

  private

  def query_attr
    params[:format].to_sym
  end

  def search_parcely_by_params
    return nil if params[:parcela].blank?

    permitted = params[:parcela].permit(:katastralni_uzemi, :parcela)
    katastralni_uzemi = permitted[:katastralni_uzemi]
    parcela = permitted[:parcela]
    return nil if katastralni_uzemi.blank? || parcela.blank?

    Parcela.parcely_podle_katuz(parcela, katastralni_uzemi).limit(50)
  end
end
