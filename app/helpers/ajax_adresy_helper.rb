module AjaxAdresyHelper

  def sanitize_to_id(name)
    name.to_s.gsub(']', '').gsub(/[^-a-zA-Z0-9:.]/, "_")
  end


  def nezbytnosti_pro_naseptavac
    content_for(:stylesheets, stylesheet_link_tag('adresy_autocompleter.css')) #odkaz na /app/assets/stylesheets/naseptavac/index.css
    content_for(:javascripts, javascript_include_tag('add_jquery.js', :charset=>"utf-8"))
    content_for(:javascripts, javascript_include_tag('naseptavac/adresy_autocompleter.jquery', :charset=>"utf-8")) #zpracovani vyberu v naseptavani, menit podle potreby
  end

  #je potreba pred prvnim pouzitim vlozit nezbytnosti pro pouziti naseptavace
  #helper: nezbytnosti_pro_naseptavac
  def vloz_adresu_jq3(id)
    # @temp = nil
    # instance_variable_set("@temp", "@#{id}")
    eval("adresa = @" + id)  #napr: @adresa_nem
    adresa = Adresa.new if adresa.blank?
    #    puts("vloz_adresu_jq3(#{id}, #{path})")
    #    puts("ADRESA[#{id}]: #{(adresa)}")

    #nastavime kod adresy do formulare, pokud ho ma
    if (adresa.blank? || !adresa.respond_to?(:kod_adresy) || adresa.kod_adresy.to_s.blank?)
      init_kod_adresy = -1
    else
      init_kod_adresy = adresa.kod_adresy
    end

    #definice nazvu typu poli
    obec_name = "obec"
    ulice_name = "ulice"
    cisla_name = "cisla"

    #definice  "name"  jednotlivých kolonek/policek
    name_obec = "#{id}[#{obec_name}]"
    name_ulice = "#{id}[#{ulice_name}]"
    name_cisla = "#{id}[#{cisla_name}]"
    name_kod = "#{id}[kod]"

    co_cp = adresa.cislo_popisne.to_s + (adresa.cislo_orientacni.to_s.blank? ? "" : "/" + adresa.cislo_orientacni.to_s )
    co_cp = adresa.cislo_evidencni.to_s if co_cp.blank? && !adresa.cislo_evidencni.blank?

    #vytvorime adresni tabulku , naseptavace se vazi vazan na  DIVy s tridou 'pole_s_adresnim_naseptavacem'

    adr_blok= "<!-- adresni blok s naseptavanim pres jQuery -->"
    #adr_blok+= "\n#{error_messages_for(id)}"
    adr_blok+= "\n<table id=\"#{id}\" class=\"adresni_tabulka #{ (init_kod_adresy == -1) ? "neuplna" : "uplna"}\">"
    adr_blok+= "\n  <tr><td class=\"label\"><label for=\"#{name_obec}\">Obec</label></td>"
    adr_blok+= "\n      <td><div class='pole_s_adresnim_naseptavacem'>"
    adr_blok+= "\n            #{text_field_tag(name_obec, adresa.obec, :autocomplete => "off", "data-typ_volani"=> "1", "data-pocet_vysledku" => "10", "data-min_chars" =>"3", "data-predchozi_id"=>"" )}"
    adr_blok+= "\n          </div>"
    adr_blok+= "\n      </td>"
    adr_blok+= "\n  </tr>"

    adr_blok+= "\n  <tr><td class=\"label\"><label for=\"#{name_ulice}\">Ulice</label></td>"
    adr_blok+= "\n      <td><div class='pole_s_adresnim_naseptavacem'>"
    adr_blok+= "\n            #{text_field_tag(name_ulice, adresa.ulice, :autocomplete => "off", "data-typ_volani"=> "2", "data-pocet_vysledku" => "10", "data-min_chars" =>"3",  "data-predchozi_id"=>"zatim nenastaveno" )}"
    adr_blok+= "\n          </div>"
    adr_blok+= "\n      </td>"
    adr_blok+= "\n  </tr>"

    adr_blok+= "\n  <tr><td class=\"label\"><label for=\"#{name_cisla}\">ČP/ČO</label></td>"
    adr_blok+= "\n      <td><div class='pole_s_adresnim_naseptavacem'>"
    adr_blok+= "\n            #{text_field_tag(name_cisla, co_cp, :autocomplete => "off", :size => 10, "data-typ_volani"=> "2", "data-pocet_vysledku" => "10", "data-min_chars" =>"1",  "data-predchozi_id"=>"zatim nenastaveno" )}"
    adr_blok+= "\n          </div>"
    adr_blok+= "\n      </td>"
    adr_blok+= "\n  </tr>"
    adr_blok+= "\n</table>"

    adr_blok+= "\n#{hidden_field_tag(name_kod, init_kod_adresy)}"

    return adr_blok.html_safe

  end
end
