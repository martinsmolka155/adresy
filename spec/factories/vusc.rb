FactoryBot.define do
  factory :TypVusc, class: Typ::Vusc do
    sequence(:kod) { |n| 30_000 + n }
    sequence(:nazev) { |n| "Kraj #{n}" }
    nespravny { false }
    id_trans_ruian { 1 }
    nuts_lau { 'CZ010' }
    plati_od { 1.year.ago }
    nz_id_globalni { 1 }
    zmena_grafiky { false }
    definicni_bod_x { 1 }
    definicni_bod_y { 1 }
  end

  factory :Vusc, class: Vusc do
    sequence(:kod) { |n| 30_000 + n }
    sequence(:nazev) { |n| "Kraj #{n}" }
    nespravny { false }
    id_trans_ruian { 1 }
    nuts_lau { 'CZ010' }
    plati_od { 1.year.ago }
    nz_id_globalni { 1 }
    zmena_grafiky { false }
    definicni_bod_x { 1 }
    definicni_bod_y { 1 }
  end
end
