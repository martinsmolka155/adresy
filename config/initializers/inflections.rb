# Be sure to restart your server when you modify this file.

# Add new inflection rules using the following format
# (all these examples are active by default):
ActiveSupport::Inflector.inflections do |inflect|
  #   inflect.plural /^(ox)$/i, '\1en'
  #   inflect.singular /^(ox)en/i, '\1'
  #   inflect.irregular 'person', 'people'
  #   inflect.uncountable %w( fish sheep )
  inflect.irregular 'nastaveni', 'nastaveni'

  inflect.irregular 'adresa', 'adresy'
  inflect.irregular 'adresni_misto', 'adresni_mista'
  inflect.irregular 'adresni_posta', 'adresni_posty'
  inflect.irregular 'bonit_dily_parcel', 'bonity_dilu_parcel'
  inflect.irregular 'cast_obce', 'casti_obci'
  inflect.irregular 'detailni_tea', 'detailni_tea'
  inflect.irregular 'detailni_tea_ad', 'detailni_tea_ad'
  inflect.irregular 'hlavicka', 'hlavicky'
  inflect.irregular 'katastralni_uzemi', 'katastralni_uzemi'
  inflect.irregular 'kraj', 'kraje'
  inflect.irregular 'momc', 'momc'
  inflect.irregular 'mop', 'mop'
  inflect.irregular 'obec', 'obce'
  inflect.irregular 'okres', 'okresy'
  inflect.irregular 'orp', 'orp'
  inflect.irregular 'parcela', 'parcely'
  inflect.irregular 'pou', 'pou'
  inflect.irregular 'region_soudrznosti', 'regiony_soudrznosti'
  inflect.irregular 'spravni_obvod', 'spravni_obvody'
  inflect.irregular 'stat', 'staty'
  inflect.irregular 'stavebni_objekt', 'stavebni_objekty'
  inflect.irregular 'stavebni_objekt_cd', 'stavebni_objekt_cd '
  inflect.irregular 'ulice', 'ulice'
  inflect.irregular 'vusc', 'vusc'
  inflect.irregular 'zanikly_prvek', 'zanikle_prvky'
  inflect.irregular 'zpusob_ochrany_objektu', 'zpusoby_ochrany_objektu'
  inflect.irregular 'zpusob_ochrany_pozemku', 'zpusoby_ochrany_pozemku'
  inflect.irregular 'zsj', 'zsj'
  inflect.irregular 'transakce', 'transakce'
  inflect.irregular 'zruseny_prvek', 'zrusene_prvky'
  inflect.irregular 'index_momc_casti_obce','index_momc_casti_obce'
  #inflect.irregular 'definicni_bod', 'definicni_body'
end
#
#
# These inflection rules are supported but not enabled by default:
# ActiveSupport::Inflector.inflections(:en) do |inflect|
#   inflect.acronym 'RESTful'
# end
