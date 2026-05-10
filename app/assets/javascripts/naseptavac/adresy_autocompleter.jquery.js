//= require ./modified_ausu_autosuggest.jquery

/*
 *Po nahrani DOM se na objekty (DIV kolem INPURTu) s tridou 'pole_s_adresnim_naseptavacem' prilepi naseptavani
 */
$(document).ready(function () {
    $.fn.autosuggest({
        className: 'pole_s_adresnim_naseptavacem', // user specified - required
        methodType: 'GET', // 'POST' or 'GET' (set to POST as default)
        dataSource: "/autocompleter", //url na akci do vasi aplikace, ktere pak komunikuje s adresy.smartfin.local
        dataType: "xml",
        minChars: 4, // How many characters are required before a suggestion appears. Can be overwritten for specified field by atribut "data-min_chars"
        FadeTime: 100, // Time (in milliseconds) it takes for the list to fade out.
        rtnIDs: false, // true or false (set to false as default) - insert attribut "data-id" from selected option to input with the same name + suffix "_id" (INPUT "adresa_nem_obec" => "Olomouc", "adresa_nem_obec_id" => 123).
        cache: true,
        suggestOn: "change",
        //suggestOn: "timeout",
        repeatIntervalSeconds:1, // interval for timeout
        contentType: "application/x-www-form-urlencoded; charset=UTF-8",
        addParams: ''          // User specified parameters, separated by ampersand ( & ) : "page=index&show=true"
    });
});


/*
 * naseptavani je tvoreno jako skryty DIV s UL. Jednotlive napovedy jsou jako LI.
 * ----- NIZE JSOU METODY, KTERE DOPLNUJI FUNKCI AUTOSUGGESTU ----
 * 
 *   autosuggest_process_selection(field,selected_li) - akce navazana na vyber prvku (tj. kliknuti) z naseptavane nabidky
 *   autosuggest_process_html_response(html , $suggester_div_ul) - vytvoreni obsahu napovedy (<li></li>) z HTML dat ziskanych AJAXem
 *   autosuggest_process_xml_response(xml , $suggester_div_ul) - vytvoreni obsahu napovedy (<li></li>) z XML dat ziskanych AJAXem
 */

/*Autosuggest po vyberu z nabidky sam priradi:
 *-obsah vybraneho LI do INPUTU (napr. : trvala_adresa_obec)
 *- pokud je v initu (vyse v tomto souboru) nastaveno " rtnIDs: true," tak i hodnotu atributu "data-id" z vybraneho LI do ID INPUTU (napr. : trvala_adresa_obec_id ; vetsinou hidden)
 *Potom zavola funkci  autosuggest_process_selection(field,selected_li) , kde field je ten prvni INPUT (trvala_adresa_obec) a selected_li vybrana polozka napovedy (cely node <li>)
 *
 *Ukolem funkce nize je tedy urcit ktery typ pole a volani ma nasledovat ve zpracovani (podle toho co bylo ted vybrano)
 *To zjistuje z atributu "data-field_type" z vybraneho LI.
 *Nasledne pak nastavi atributy "data-dependence" (na id vybrane vyse) a "data-type" na typ dotazu pro IS adresy (ulice/cislo/obec).
 *Autosuggester automaticky posila v AJAx dotazu vsechny atributy daneho INPUTu, ktere zacinaji na "data-..."
 *
 *Pokud bych napovidal jen jedno pole a chtel jen ID, tak muze byt metoda autosuggest_process_selection(field, selected_li) vlastně prázdná.
 */
function autosuggest_process_selection(field, selected_li) {
    // alert("Zpracovavam");
    var field_id = field.id;
    //alert("Zpracovavam "+field_id+"\nvybrano: "+field.value+" => \n"+("#"+field_id+"_id")+": "+($("#"+field_id+"_id").val())+" pocet vysledku:"+$(field).attr("data-pocet_vysledku"));

    var adresni_tabulka = $(field).parents("table");

    //var vybrany_text=$(field_id).val();

    //var suggesterUlNode=$(field).siblings(".ausu_suggestions_box").find("ul");
    var vybrana_li_polozka = selected_li; //suggesterUlNode.find('li[data-id="'+vybrane_id+'"]');
    var vybrane_id = vybrana_li_polozka.attr("data-id");

//    alert("VybraneID"+vybrane_id);
    //hodnota i ID je uz zapsano, musime jen urcit nasledujici pole typ dotazu a "dependence" pro nej;
    var field_type = vybrana_li_polozka.attr("data-field_type");
    if (vybrane_id == "klikni_pro_vice") {
        //alert("Zpracovavam "+field.get(0).tagName+": "+field.attr("id")+" pocet vysledku:"+field.attr("data-pocet_vysledku"));

        $(field).attr("data-pocet_vysledku",($(field).attr("data-pocet_vysledku")*2)); //nastaveni poctu zobrazovanych vysledku na dvojnasobek
        //a ted si vynutit znovunacteni
        //bud vyvolat spravny event nebo suggest(fieldVal, inputField.id);
        $(field).trigger('keyup')
    }
    else {
        $(field).val(selected_li.text()); //nastaveni vybrane hodnoty
        if (field_type == "obec") {
            //  alert("Obec");
            //najdeme input "ulice" a nastavime mu odpovidajici data-atributy;
            adresni_tabulka.find("#" + adresni_tabulka.attr("id") + "_cisla").val("");
            adresni_tabulka.find("#" + adresni_tabulka.attr("id") + "_kod").val("");
            adresni_tabulka.removeClass("uplna");
            adresni_tabulka.addClass("neuplna");
            var next_input = adresni_tabulka.find("#" + adresni_tabulka.attr("id") + "_ulice");
            next_input.attr("data-predchozi_id", vybrane_id);
            next_input.attr("data-typ_volani", 2);
            next_input.val("");
            next_input.focus();

        } else if (field_type == "cast_obce") {
            // alert("Cast obce");
            adresni_tabulka.find("#" + adresni_tabulka.attr("id") + "_ulice").val("");
            adresni_tabulka.find("#" + adresni_tabulka.attr("id") + "_kod").val("");
            adresni_tabulka.removeClass("uplna");
            adresni_tabulka.addClass("neuplna");

            var next_input = adresni_tabulka.find("#" + adresni_tabulka.attr("id") + "_cisla");
            next_input.attr("data-predchozi_id", vybrane_id);
            next_input.attr("data-typ_volani", 5);
            next_input.val("");
            next_input.focus();

        } else if (field_type == "ulice") {
            //   alert("Ulice");
            adresni_tabulka.removeClass("uplna");
            adresni_tabulka.addClass("neuplna");

            var next_input = adresni_tabulka.find("#" + adresni_tabulka.attr("id") + "_cisla");
            next_input.attr("data-predchozi_id", vybrane_id);
            next_input.attr("data-typ_volani", 4);
            next_input.val("");
            next_input.focus();

        } else if (field_type == "ulice_bez_id") {
            //   alert("Ulice bez ID");
            adresni_tabulka.removeClass("uplna");
            adresni_tabulka.addClass("neuplna");

            var next_input = adresni_tabulka.find("#" + adresni_tabulka.attr("id") + "_cisla");
            next_input.attr("data-predchozi_id", vybrane_id);
            next_input.attr("data-typ_volani", 5);
            next_input.val("");
            next_input.focus();

        } else if (field_type == "cislo") {
            //alert("Cislo");
//            var next_input = adresni_tabulka.find("#" + adresni_tabulka.attr("id") + "_kod");
            var next_input = $("#" + adresni_tabulka.attr("id") + "_kod");
//            alert(adresni_tabulka.attr("id") + "_kod");
//            alert(vybrane_id);
            next_input.val(vybrane_id);
            adresni_tabulka.removeClass("neuplna");
            adresni_tabulka.addClass("uplna");


        } else {
            //alert("default for: " + vybrana_li_polozka.attr("data-field_type"));
        }
    }

}

/*
 *Vytvoreni obsahu napovedniho boxu (polozky <li>) z HTML dat, vracenych z AJAX volani.
 */
function autosuggest_process_html_response(html, $suggester_div_ul) {
    // alert("procesing HTML");
    $suggester_div_ul.html(html);
}

/*
 *Vytvoreni obshu napovedniho boxu (polozky <li>) z XML dat, vracenych z AJAX volani.
 * volani maji nekolik typu:
 * 1)hledam obec => typ[1] (bez nadrazeneho kodu)
 * 2a)ziskal jsem obec i cast obce => hledam cislo => typ[5] (nadrazeny kod je cast obce)
 * 2b)ziskal jsem jen obec => hledam ulici => typ[2]
 * 3a) nasel jsem ulici s NEPRAZDNYM KODEM ULICE => hledam cislo => typ[4] (nadrazeny kod je kod ulice)
 * 3b) nasel jsem ulici s PRAZDNYM KODEM ULICE => hledam cislo => typ[5] (nadrazeny kod je kod casti obce)
 */
function autosuggest_process_xml_response(xml, $suggester_div_ul) {
    //  alert("procesing XML");
    var ajax_call_type = 0;
    var data_field_type = "";

    $suggester_div_ul.children().remove(); //odstranime predchozi naseptani

    //alert("records:"+$(xml).find('record').length);
    var records = $(xml).find('object');

    records.each(function () {
        var $record = $(this);
        if ($record.children().length == 0) return true; //bylo vraceno pole <objects> s jednim PRAZDNYM zaznamem <object>

        //dotaz na obec; typ=1   
        var obec = $record.find('nazev-obce').text();
        var okres = $record.find('nazev-okresu').text();
        var cast = $record.find('nazev-casti-obce').text();
        var kod_obce = $record.find('kod-obce').text();
        var kod_casti_obce = $record.find('kod-casti-obce').text();
        var psc = $record.find('psc').text();

        //dotaz na ulici; typ=2
        //     var cast = $record.find('nazev-casti-obce').text();
        //      var kod_cast = $record.find('kod-casti-obce').text();
        var kod_ulice = $record.find('kod-ulice').text(); //MUZE BYT I NIL pri hledani ulice!!
        var ulice = $record.find('nazev-ulice').text();

        //dotaz na cislo; typ = 4 (pres ulici s kodem)  nebo typ = 5 (primo z casti obce , nebo ulice bez kodu)
        //      var ulice = $record.find('nazev-ulice').text();
        var cislop = $record.find('cislo-popisne').text();
        var cisloo = $record.find('cislo-orientacni').text();
        var kod_adresy = $record.find('kod-adresy').text();

        var ws_id = -1;
        var text_nabidky = "neni"

        if (obec != "") {
            // zpracovavame naseptavani obce
            if (kod_casti_obce == "") {
                ws_id = kod_obce;
                data_field_type = "obec";
                text_nabidky = obec + ', ' + cast + ' [' + okres + ']' + ', ' + psc;
            } else {
                ws_id = kod_casti_obce;
                data_field_type = "cast_obce";
                text_nabidky = obec + ', ' + cast + ' [' + okres + ']' + ', ' + psc;
            }
        } else if (ulice != "" && cislop == "") {
            //zpracovavame naseptavani ulice
            if (kod_ulice == "") {
                ws_id = kod_casti_obce;
                data_field_type = "ulice_bez_id";
                text_nabidky = cast + ', ' + ulice;
            } else {
                ws_id = kod_ulice;
                data_field_type = "ulice";
                text_nabidky = cast + ', ' + ulice;
            }
        } else {
            //naseptavame cislo popisne
            ws_id = kod_adresy;
            data_field_type = "cislo";

            //kdyz se jedna o cislo evidencni vypisuji jen ho
            if (cislop.indexOf("e") >= 0){
                text_nabidky = cislop + ((ulice != '') ? ' [ulice: ' + ulice + ']' : '');
            }else{
                text_nabidky = cislop + ((cisloo != '' ) ? "/" + cisloo : '') + ((ulice != '') ? ' [ulice: ' + ulice + ']' : '');
            }
        }

        // z textu nabidky odstranime pripadne dvojite mezery
        $suggester_div_ul.append('<li data-id=' + ws_id + ' data-field_type="' + data_field_type + '">' + text_nabidky.replace(/\s+/g, ' ').replace(/^\s\s*/, '').replace(/\s\s*$/, '') + '</li>');

    })  //cyklus pres vsechny recordy

    //a radek pro rozsireni pocet nabidek
    // bylo by lepsi: najdeme aktualni nastaveni poctu a pokud je zaznamu stejne, zobrazime tuhle nabidku
    var pozadovany_pocet_nabidek = $suggester_div_ul.parent().siblings('input').attr("data-pocet_vysledku");
//    alert("zaznamu:"+records.length+"  pozadovano:"+pozadovany_pocet_nabidek);
    if((pozadovany_pocet_nabidek - records.length) == 0 ) {
        $suggester_div_ul.append('<li class="klikni_pro_vice" data-id="klikni_pro_vice" data-field_type="' + data_field_type + '">-- Klikni pro více --</li>');
    }
}





