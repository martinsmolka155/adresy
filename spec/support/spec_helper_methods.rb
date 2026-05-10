module SpecHelperMethods
  # Build a minimal RUIAN address hierarchy using Typ factories.
  # All params are optional — blank strings are treated as "use default".
  def zaloz_adresu(kr_nazev = '', ok_nazev = '', ob_nazev = '', co_nazev = '', ul_nazev = '', am_cd = 0, am_co = 0, am_pi = '', am_psc = 0, am_kod = 0, so_typ_kod = 1, ob_kod = nil, co_kod = nil, ul_kod = nil)
    @vusc1 = create(:TypVusc, nazev: kr_nazev)
    @okres1 = create(:TypOkres, vusc_kod: @vusc1.kod, nazev: ok_nazev)

    if ob_nalezena = Obec.where(ob_kod ? { kod: ob_kod } : '1 = 1').where(nazev: ob_nazev).first
      @obec1 = ob_nalezena
    else
      ob = {}
      ob[:okres_kod] = @okres1.kod
      ob[:nazev] = ob_nazev unless ob_nazev == ''
      ob[:kod] = ob_kod if ob_kod
      @obec1 = create(:TypObec, ob)
    end

    if co_nalezena = CastObce.where(co_kod ? { kod: co_kod } : '1 = 1').where(nazev: co_nazev).first
      @castobce1 = co_nalezena
    else
      co = {}
      co[:obec_kod] = @obec1.kod
      co[:nazev] = co_nazev unless co_nazev == ''
      co[:kod] = co_kod if co_kod
      @castobce1 = create(:TypCastObce, co)
    end

    so = {}
    so[:cobce_kod] = @castobce1.kod
    so[:typ_kod] = so_typ_kod
    @stavobj1 = create(:TypStavebniObjekt, so)

    if ul_nalezena = Ulice.where(ul_kod ? { kod: ul_kod } : '1 = 1').where(obec_kod: @obec1.kod, nazev: ul_nazev).first
      @ulice1 = ul_nalezena
    else
      ul = {}
      ul[:obec_kod] = @obec1.kod
      ul[:nazev] = ul_nazev unless ul_nazev == ''
      ul[:kod] = ul_kod if ul_kod
      @ulice1 = create(:TypUlice, ul)
    end

    if am_nalezeno = AdresniMisto.where(kod: am_kod, ulice_kod: @ulice1.kod, adrp_psc: am_psc, cislo_domovni: am_cd, cislo_orientacni_hodnota: am_co, cislo_orientacni_pismeno: am_pi).first
      @adresnimisto1 = am_nalezeno
    else
      am = {}
      am[:kod] = am_kod unless am_kod == 0
      am[:stavobj_kod] = @stavobj1.kod
      am[:ulice_kod] = @ulice1.kod
      am[:adrp_psc] = am_psc unless am_psc == 0
      am[:cislo_domovni] = am_cd unless am_cd == 0
      am[:cislo_orientacni_hodnota] = am_co unless am_co == 0
      am[:cislo_orientacni_pismeno] = am_pi unless am_pi == ''
      @adresnimisto1 = create(:TypAdresniMisto, am)
    end
  end
end
