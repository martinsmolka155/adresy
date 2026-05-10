FactoryBot.define do
  factory :TypKraj, class: Typ::Kraj do
    sequence(:kod) { |n| 10 + n }
    sequence(:nazev) { |n| "Kraj #{n}" }
    nespravny { false }
    id_trans_ruian { 1 }
    plati_od { 1.year.ago }
    nz_id_globalni { 1 }
    zmena_grafiky { false }
    definicni_bod_x { 1 }
    definicni_bod_y { 1 }
  end
end
