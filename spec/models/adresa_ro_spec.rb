#encoding: utf-8
require "spec_helper"

describe 'Konkrétní adresy na ostré db' do
  before :each do
    # zaloz_adresu(kr_nazev = '', ok_nazev = '', ob_nazev = '', co_nazev = '', ul_nazev = '', am_cd = 0, am_co = 0, am_pi = '', am_psc = 0, am_kod = 0, so_typ_kod = 1)
    zaloz_adresu('Jihomoravský kraj', 'Blansko', 'Blansko', 'Olešná', nil, 27, nil, '', 67801, 15206858, 2)
    zaloz_adresu('Olomoucký kraj', 'Olomouc', 'Olomouc', 'Nová Ulice', 'Hněvotínská', 241, 52, '', 77900, 25056638, 1)
    zaloz_adresu('Olomoucký kraj', 'Olomouc', 'Olomouc', '', 'Mišákova', 16, nil, '', 77900, 23332531, 1)
    zaloz_adresu('Olomoucký kraj', 'Olomouc', 'Olomouc', 'Černovír', 'Čelakovského', 1, 7, '', 77900, 25257218, 1)
    zaloz_adresu('Olomoucký kraj', 'Olomouc', 'Olomouc', 'Černovír', 'Čelakovského', 1, 7, '', 77900, 25257218, 1)
    zaloz_adresu('Středočeský kraj', 'Mělník', 'Chlumín', 'Chlumín', nil, 136, nil, '', 27743, 2058928, 1)
    zaloz_adresu('Olomoucký kraj', 'Olomouc', 'Hlubočky', 'Hrubá Voda', nil, 27, nil, '', 78361, 16149441, 1)
    zaloz_adresu('Olomoucký kraj', 'Olomouc', 'Hlubočky', 'Hlubočky', nil, 27, nil, '', 78361, 16130171, 1)

  end

  it "najde Hněvotínskou s plnou adresou" do
    a = Adresa.pro_kod(25056638)

    a.cislo_popisne.should == 241
    a.psc.should == 77900
    a.cislo_orientacni.should == '52'
    a.cast_obce.should == 'Nová Ulice'
    a.obec.should == 'Olomouc'
    a.ulice.should == 'Hněvotínská'
    a.okres.should == 'Olomouc'
  end


  it 'najde kod pro adresu Misakova 16' do
    a = Adresa.pro_data(nil, nil, "Olomouc", nil, "Misakova", nil, "16", nil, 77900)
    a.kod.should == 23332531
    a.ulice.should == "Mišákova"
  end

  it 'najde kod pro adresu Celakovskeho 7' do
    a = Adresa.pro_data(nil, "Olomouc", "Olomouc", "Černovír", "Čelakovského", "1", "7", nil, 77900)
    a.ulice.should == "Čelakovského"
    a.kod.should == 25257218
  end

  it 'najde adresu s kodem pro kod 25257218' do
    a = Adresa.pro_kod(25257218)

    a.psc.should == 77900
    a.ulice.should == "Čelakovského"
    a.okres.should == "Olomouc"
    a.obec.should == "Olomouc"
    a.cislo_popisne.should == 1
    a.cislo_evidencni.should == nil
    a.kraj.should == "Olomoucký kraj"
    a.cast_obce.should == "Černovír"
    a.cislo_orientacni.should == "7"
  end

  it 'najde adresu s kodem pro kod 2058928' do
    a = Adresa.pro_kod(2058928)

    #a[0"]["stav"].should =="1"
    a.psc.should == 27743
    a.ulice.should == nil
    a.okres.should == "Mělník"
    a.obec.should == "Chlumín"
    a.kraj.should == "Středočeský kraj"
    a.cast_obce.should == "Chlumín"
    a.cislo_orientacni.should == ""
    a.cislo_popisne.should == 136
    a.cislo_orientacni.should == ""
  end

  it 'najde adresu s kodem pro kod 16149441' do
    a = Adresa.pro_kod(16149441)

    #a[0"]["stav"].should =="1"
    a.psc.should == 78361
    a.ulice.should == nil
    a.okres.should == "Olomouc"
    a.obec.should == "Hlubočky"
    a.cislo_popisne.should == 27
    a.cislo_evidencni.should == nil
    a.kraj.should == "Olomoucký kraj"
    a.cast_obce.should == "Hrubá Voda"
    a.cislo_orientacni.should == ""
  end

  it 'najde kod pro adresu Hlubocky 27' do
    a = Adresa.pro_data(nil, nil, "Hlubočky", "Hlubočky", nil, "27", nil, nil, 78361)
    a.ulice.should == nil
    a.kod.should == 16130171
  end

  it 'najde adresu s kodem pro kod 15206858' do
    a = Adresa.pro_kod(15206858)

    #a[0"]["stav"].should =="1"
    a.psc.should == 67801
    a.ulice.should == nil
    a.okres.should == "Blansko"
    a.obec.should == "Blansko"
    a.cislo_popisne.should == nil
    a.cislo_evidencni.should == 27
    a.kraj.should == "Jihomoravský kraj"
    a.cast_obce.should == "Olešná"
    a.cislo_orientacni.should == ""
  end

  # Regrese: Praha (obec 554782) ma v RUIANu okres_kod NULL (lezi pres 10 okresu).
  # INNER JOIN na okres/vusc by vsechny radky Prahy zahodil -> naseptavac obce
  # vracel prazdno a vyber adresy se neresil. Joins musi byt LEFT OUTER.
  describe 'obec s NULL okres_kod (Praha)' do
    before :each do
      zaloz_adresu('Hlavní město Praha', 'Hlavní město Praha', 'Praha', 'Žižkov', 'Husitská', 1, nil, '', 13000, 90000001, 1)
      @obec1.update_column(:okres_kod, nil)
    end

    it 'naseptavac obce najde Prahu i bez okresu' do
      vysledek = Adresa.new.autocompleter(1, 'Praha', nil, 10)
      vysledek.map { |r| r['nazev_obce'] }.should include('Praha')
    end

    it 'pro_kod vrati prazskou adresu (okres nil) bez vypadku' do
      a = Adresa.pro_kod(90000001)
      a.should_not be_nil
      a.obec.should == 'Praha'
      a.cast_obce.should == 'Žižkov'
      a.okres.should be_nil
    end
  end

end