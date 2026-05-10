FactoryBot.define do
  factory :TypStavebniObjekt, class: Typ::StavebniObjekt do
    sequence(:kod) { |n| 20_000_000 + n }
    nespravny { 0 }
    identifikacni_parcela_id { 1 }
    sequence(:budova_id) { |n| 100_000 + n }
    dokonceni { 1.year.ago }
    je_vytah_kod { 1 }
    zmena_grafiky { false }
    druh_konstrukce_kod { 1 }
    zmena_detailu { false }
    obestaveny_prostor { 1 }
    pocet_bytu { 1 }
    pocet_podlazi { 1 }
    podlahova_plocha { 1 }
    pripoj_el_energie { true }
    pripoj_kanal_sit_kod { 1 }
    pripoj_plyn_kod { 1 }
    pripoj_vodovod_kod { 1 }
    typ_kod { 1 }
    zastavena_plocha { 1 }
    zpusob_vytapeni_kod { 1 }
    zpusob_vyuziti_kod { 1 }
    id_trans_ruian { 30 }
    plati_od { 1.year.ago }
    nz_id_globalni { 1 }
    definicni_bod_x { 1 }
    definicni_bod_y { 1 }
  end

  factory :StavebniObjekt, class: StavebniObjekt do
    sequence(:kod) { |n| 20_000_000 + n }
    nespravny { false }
    identifikacni_parcela_id { 1 }
    sequence(:budova_id) { |n| 100_000 + n }
    dokonceni { 1.year.ago }
    je_vytah_kod { 1 }
    zmena_grafiky { false }
    druh_konstrukce_kod { 1 }
    zmena_detailu { false }
    obestaveny_prostor { 1 }
    pocet_bytu { 1 }
    pocet_podlazi { 1 }
    podlahova_plocha { 1 }
    pripoj_el_energie { true }
    pripoj_kanal_sit_kod { 1 }
    pripoj_plyn_kod { 1 }
    pripoj_vodovod_kod { 1 }
    typ_kod { 1 }
    zastavena_plocha { 1 }
    zpusob_vytapeni_kod { 1 }
    zpusob_vyuziti_kod { 1 }
    id_trans_ruian { 30 }
    plati_od { 1.year.ago }
    nz_id_globalni { 1 }
    definicni_bod_x { 1 }
    definicni_bod_y { 1 }
  end
end
