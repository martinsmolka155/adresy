xml.instruct!
xml.zrusene_prvky do
  xml.adresni_mista do
    @zrusena_am.each do |zp|
      xml.adresni_misto do
        xml.kod zp.id_prvku
        xml.datum_zruseni zp.datum_zruseni
      end
    end
  end
  xml.parcely do
    @zrusena_pa.each do |zp|
      xml.parcela do
        xml.kod zp.id_prvku
        xml.datum_zruseni zp.datum_zruseni
      end
    end
  end
  xml.stavebni_objekty do
    @zrusena_so.each do |zp|
      xml.stavebni_objekt do
        xml.kod zp.id_prvku
        xml.datum_zruseni zp.datum_zruseni
      end
    end
  end
end