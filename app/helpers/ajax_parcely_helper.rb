module AjaxParcelyHelper

  def sanitize_to_id(name)
    name.to_s.gsub(']', '').gsub(/[^-a-zA-Z0-9:.]/, "_")
  end


  def nezbytnosti_pro_naseptavac
    content_for(:stylesheets, stylesheet_link_tag('adresy_autocompleter.css')) #odkaz na /app/assets/stylesheets/naseptavac/index.css
    content_for(:javascripts, javascript_include_tag('add_jquery.js', :charset=>"utf-8"))
    content_for(:javascripts, javascript_include_tag('naseptavac/parcely_autocompleter.jquery', :charset=>"utf-8")) #zpracovani vyberu v naseptavani, menit podle potreby
  end

  #je potreba pred prvnim pouzitim vlozit nezbytnosti pro pouziti naseptavace
  #helper: nezbytnosti_pro_naseptavac
  def vloz_parcelu_jq(id)

    parcela = instance_variable_get("@#{id}")  #napr: @parcela_nem
    parcela = Parcela.new if parcela.blank?

    #nastavime kod parcely do formulare, pokud ho ma
    if (parcela.blank? || parcela.id.to_s.blank?)
      init_id_parcely = -1
    else
      init_id_parcely = parcela.id
    end

    #definice nazvu typu poli
    katastralni_uzemi_name = "katastralni_uzemi"
    parcela_name = "parcela"

    #definice  "name"  jednotlivých kolonek/policek
    name_katastralni_uzemi = "#{id}[#{katastralni_uzemi_name}]"
    name_parcela = "#{id}[#{parcela_name}]"
    name_kod = "#{id}[kod]"

    parcela_cislo = parcela.kmenove_cislo.to_s + (parcela.poddeleni_cisla.to_s.blank? ? "" : "/" + parcela.poddeleni_cisla.to_s )

    #vytvorime parcelni tabulku , naseptavace se vazi vazan na  DIVy s tridou 'pole_s_adresnim_naseptavacem'

    adr_blok= "<!-- parcelni blok s naseptavanim pres jQuery -->"
    #adr_blok+= "\n#{error_messages_for(id)}"
    adr_blok+= "\n<table id=\"#{id}\" class=\"adresni_tabulka #{ (init_id_parcely == -1) ? "neuplna" : "uplna"}\">"
    adr_blok+= "\n  <tr><td class=\"label\"><label for=\"#{name_katastralni_uzemi}\">Číslo kat. ú.</label></td>"
    adr_blok+= "\n      <td><div class='pole_s_parcelnim_naseptavacem'>"
    adr_blok+= "\n            #{text_field_tag(name_katastralni_uzemi, parcela.katuz_kod, :autocomplete => "off", :size => 10, "data-typ_volani"=> "1", "data-pocet_vysledku" => "10", "data-min_chars" =>"3", "data-predchozi_id"=>"" )}"
    adr_blok+= "\n          </div>"
    adr_blok+= "\n      </td>"
    adr_blok+= "\n  </tr>"

    adr_blok+= "\n  <tr><td class=\"label\"><label for=\"#{name_parcela}\">Číslo parcely</label></td>"
    adr_blok+= "\n      <td><div class='pole_s_parcelnim_naseptavacem'>"
    adr_blok+= "\n            #{text_field_tag(name_parcela, parcela_cislo, :autocomplete => "off", :size => 10, "data-typ_volani"=> "2", "data-pocet_vysledku" => "10", "data-min_chars" =>"1",  "data-predchozi_id"=>"zatim nenastaveno" )}"
    adr_blok+= "\n          </div>"
    adr_blok+= "\n      </td>"
    adr_blok+= "\n  </tr>"
    adr_blok+= "\n</table>"

    adr_blok+= "\n#{hidden_field_tag(name_kod, init_id_parcely)}"

    return adr_blok.html_safe

  end
end
