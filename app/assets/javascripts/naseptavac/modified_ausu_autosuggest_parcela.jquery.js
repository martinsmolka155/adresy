/* MODIFIED by Foton */

/* ORIGINAL
 * AUSU jQuery-Ajax Auto Suggest
 * http://www.oslund.ca/
 *
 * @version
 * 1.0.1 (Jan 28 2011)
 *
 * @copyright
 * Copyright (C) 2011 Isaac Oslund
 * Dual licensed under the MIT and GPL licenses.
 * http://www.opensource.org/licenses/mit-license.php
 * http://www.opensource.org/licenses/gpl-license.php
 */

(function ($) {
    $.fn.autosuggest2 = function (config) {

        var defaults = {
            className: 'suggest',
            methodType: 'POST',
            addParams: null,
            rtnIDs: false, //if true, script trying to serch for sibling of INPUT elememt with same id  with suffix "_id" (eg. <input id="country" /> <input hidden id="country_id" />)
            dataSource: 'data.php',
            dataType: "html",
            minChars: 4,
            suggestOn: "change", //or timeout
            repeatIntervalSeconds: 1, // interval for timeout
            fadeTime: 100
        };

        var config = $.extend(defaults, config);
        var data_to_send = {}; //data which will be sent in ajax call , fil it with data_to_send["key"]="value";

        config.addParams = (config.addParams != '') ? '&' + config.addParams : '';

        $('<div class="ausu_suggestions_box_parcela"><img src="/assets/autosuggest_arrow.png" /><ul></ul></div>').appendTo('.' + config.className);
        //alert("DIV apended to class "+config.className);
        $(document).on('mouseover', ".ausu_suggestions_box_parcela > ul li", function () {
            var sel = $(this).parent().find("li[class='selected']").removeClass('selected');
            $(this).addClass('selected');
        });

        $(document).on("click", ".ausu_suggestions_box_parcela > ul li", function () {
            var fieldParentSuggestDiv = $(this).parents('div.' + config.className);
            var inputField = fieldParentSuggestDiv.children('input:eq(0)'); //neslo by ten input urcit na zaklade ID?
            var inputFieldAttrId = inputField.attr("id");
            var selectedLI = $(this);
            //presunuto do autosuggest_process_selection(inputField, selectedLI);  :          $(inputField).val(selectedLI.text());
            if (config.rtnIDs == true) {
                //find element with same ID as inputField and suffix "_id"
                var inputIDField = fieldParentSuggestDiv.children("#" + inputFieldAttrId + "_id")
                inputIDField.val(selectedLI.attr("data-id"));
            }
            fieldParentSuggestDiv.children('div.ausu_suggestions_box_parcela').hide();
            autosuggest_process_selection2(inputField, selectedLI);
        });

        $("." + config.className + " > input").keyup(function (event) {
            var inputField = this;
            var fieldParentSuggestDiv = $(inputField).parents('div.' + config.className);

            if (event.which != 39 && event.which != 37 && event.which != 38 && event.which != 40 && event.which != 13 && event.which != 9) {
                if (config.suggestOn == "change") {
                    fieldVal = $(inputField).val();
                    suggest(fieldVal, inputField.id);
                } else {
                    //suggesting after timeout , do nothing
                }

            } else {

                var fieldSuggestions = fieldParentSuggestDiv.find('.ausu_suggestions_box_parcela > ul');

                switch (event.which) {
                    //arrow down
                    case 40:
                    {
                        keyEvent(fieldSuggestions, 'next');
                        break;
                    }
                    //arrow up
                    case 38:
                    {
                        keyEvent(fieldSuggestions, 'prev');
                        break;
                    }
                    //enter
                    case 13:
                    {
                        var selectedLI = fieldSuggestions.find("li[class='selected']");
                        //presunuto do autosuggest_process_selection(inputField, selectedLI);  :          $(inputField).val(selectedLI.text());
                        if (config.rtnIDs == true) {
                            //find element with same ID as inputField and suffix "_id"
                            var inputIDField = fieldParentSuggestDiv.children("#" + inputField.id + "_id")
                            inputIDField.val(selectedLI.attr("data-id"));
                        }
                        fieldParentSuggestDiv.children('div.ausu_suggestions_box_parcela').hide();
                        autosuggest_process_selection2($(inputField), selectedLI);
                        return false;
                        break;
                    }
                    case 9:
                    {
                        offFocus(this);
                        $("li").removeClass("selected");
                        break;
                    }
                }
            }
        });

        $("." + config.className).bind("keypress", function (event) {
            if (event.keyCode == 13) return false;
        });

        $(document).on("focus", ("." + config.className + " > input"), function () {
            if (config.suggestOn == "timeout") {
                //onFocus(this);
                alert("setting repeat");
                $(this).repeat(config.repeatIntervalSeconds * 1000).suggest($(this).val(), this.id);
            }
        });

        $(document).on("blur", ("." + config.className + " > input"), function () {
            offFocus(this);
            $("li").removeClass("selected");
            if (config.suggestOn == "timeout") {
                $(this).unrepeat;
            }

        });


        //collect field attibutes which start with "data-"
        // <input autocomplete="off" id="trvala_adresa_obec" name="trvala_adresa[obec]" data-myparams1="nothing" type="text" value="O" />

        function set_config_add_params() {
            // inline param separated by "&" and "="
            var parr = config.addParams.split("&");
            var pair = [];
            for (var i = 0; i < parr.length; i++) {
                pair = parr[i].split("=");
                data_to_send[pair[0]] = pair[1];

            }

        }

        function set_field_data_attributes_to_send(id) {
            field = $("#" + id);
            $(field[0].attributes).each(function () {
                if (this.nodeName.search("data-") == 0) {
                    //alert("DATAATTR: "+this.nodeName.replace("data-","")+'='+this.nodeValue) ;
                    data_to_send[this.nodeName.replace("data-", "")] = this.value;
                }
            });
            //alert("data_attributes ="+data_attributes);
        }


        //********* send ajax request and process response****************
        function suggest(dataInput, id) {
            var minChars = $('#' + id).attr("data-min_chars"); //defined for each input field in HTML attribut
            if (minChars == "") minChars = config.minChars; //default fallback for all input fields

            if (dataInput.length < minChars) {
                $('#' + id).parent('.' + config.className).children('div.ausu_suggestions_box_parcela').fadeOut();
            } else {
                $('#' + id).addClass('ausu-load');

                data_to_send["value"] = dataInput;
                data_to_send["field_id"] = id;
                set_field_data_attributes_to_send(id);
                set_config_add_params();

                $.ajax({
                    type: config.methodType,
                    url: config.dataSource,
                    dataType: config.dataType,
                    //data: to_utf8("value=" + dataInput + "&field_id=" + id + field_data_attributes(id) + config.addParams),
                    //data: to_utf8("value=" + dataInput + "&field_id=" + id ),
                    data: data_to_send,
                    cache: false
                }).done(function (response_raw, statusText, jqXHR) {
                        // do something when the request is resolved
                        var response = $(response_raw);
                        if (response.length > 0) {
                            $('#' + id).parent('div.' + config.className).children('div.ausu_suggestions_box_parcela').fadeIn();
                            var suggesterUL = $('#' + id).parent('div.' + config.className).children('div.ausu_suggestions_box_parcela').children("ul");

                            if (config.dataType == "xml") {
                                //  alert("WE have data XML");
                                autosuggest_process_xml_response2(response, suggesterUL);
                            } else {
                                //  alert("WE have data HTML");

                                autosuggest_process_html_response2(response, suggesterUL);
                                // alert("WE processed data HTML");
                            }

                            $('#' + id + ":eq(0)").removeClass('ausu-load');

                        }
                        else {
                            $('#' + id + ":eq(0)").removeClass('ausu-load');
                        }

                    }).fail(function (jqXHR, textStatus, error) {
                        alert('AJAX error in: ' + config.dataSource + ' \n' + 'error[' + jqXHR.status + ']:\n text:' + jqXHR.responseText + '\n xml:' + jqXHR.responseXML);
                    }).always(function () {
                        // maybe there is something you always want to do?
                        //alert('Always');
                    });

            }
        }

        function keyEvent(fieldChild, action) {
            yx = 0;
            fieldChild.find("li").each(function () {
                if ($(this).attr("class") == "selected")
                    yx = 1;
            });

            if (yx == 1) {
                var sel = fieldChild.find("li[class='selected']");
                (action == 'next') ? sel.next().addClass("selected") : sel.prev().addClass("selected");
                sel.removeClass("selected");
            }
            else {
                (action == 'next') ? fieldChild.find("li:first").addClass("selected") : fieldChild.find("li:last").addClass("selected");
            }
        }

        function offFocus(fieldChild) {
            var fieldParent = $(fieldChild).parents('div.' + config.className);
            fieldParent.children('div.ausu_suggestions_box_parcela').delay(config.fadeTime).fadeOut();
        }


    }

    ;

    // Funkce zajistujici spravne zakodovani UTF8
    function to_utf8(string) {
        return string; //funguje to bez překódování
        string = string.replace(/\r\n/g, "\n");
        var utftext = "";
        for (var n = 0; n < string.length; n++) {
            var c = string.charCodeAt(n);
            if (c < 128) {
                utftext += String.fromCharCode(c);
            }
            else if ((c > 127) && (c < 2048)) {
                utftext += String.fromCharCode((c >> 6) | 192);
                utftext += String.fromCharCode((c & 63) | 128);
            }
            else {
                utftext += String.fromCharCode((c >> 12) | 224);
                utftext += String.fromCharCode(((c >> 6) & 63) | 128);
                utftext += String.fromCharCode((c & 63) | 128);
            }
        }
        return utftext;
    }

})
    (jQuery);