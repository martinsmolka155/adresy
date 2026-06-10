class ZrusenePrvkyController < ApplicationController

  def index
    # load_zrusene_prvky.page(params[:page])
    @zrusene_prvky = ZrusenyPrvek.order(:datum_zruseni).page(params[:page])
  end

  def show
    load_zruseny_prvek
  end

  def new
    build_zruseny_prvek
  end

  def create
    build_zruseny_prvek
    save_zruseny_prvek or render 'new'
  end

  def edit
    load_zruseny_prvek
    build_zruseny_prvek
  end

  def update
    load_zruseny_prvek
    build_zruseny_prvek
    save_zruseny_prvek or render 'edit'
  end

  def destroy
    load_zruseny_prvek
    @zruseny_prvek.destroy
    redirect_to zrusene_prvky_path
  end

  def nacti
    od_data = params[:datum].to_date
    @zrusena_am = ZrusenyPrvek.typ_am.between_10_dni(od_data)
    @zrusena_pa = ZrusenyPrvek.typ_pa.between_10_dni(od_data)
    @zrusena_so = ZrusenyPrvek.typ_so.between_10_dni(od_data)

    respond_to do |format|
      format.xml {}
      format.json { render json: { "zrusene_adresni_mista" => @zrusena_am, "zrusene_parcely" => @zrusena_pa, "zrusene_stavebni_objekty" => @zrusena_so } }
    end
  rescue ArgumentError
    head :bad_request
  end

  def help

  end

  private

  def load_zrusene_prvky
    @zrusene_prvky ||= zruseny_prvek_scope
  end

  def load_zruseny_prvek
    @zruseny_prvek ||= zruseny_prvek_scope.find(params[:id])
  end

  def build_zruseny_prvek
    @zruseny_prvek ||= zruseny_prvek_scope.build
    @zruseny_prvek.attributes = zruseny_prvek_params
  end

  def save_zruseny_prvek
    if @zruseny_prvek.save
      redirect_to @zruseny_prvek
    end
  end

  def zruseny_prvek_params
    zruseny_prvek_params = params[:zruseny_prvek]
    zruseny_prvek_params ? zruseny_prvek_params.permit(:typ_prvku, :id_prvku, :datum_zruseni) : {}
  end

  def zruseny_prvek_scope
    ZrusenyPrvek
  end
end
