FactoryBot.define do
  factory :TypUlice, class: Typ::Ulice do
    sequence(:kod) { |n| 130_000 + n }
    sequence(:nazev) { |n| "Ulice #{n}" }
    nespravny { false }
    id_trans_ruian { 1 }
    plati_od { 1.year.ago }
    nz_id_globalni { 1 }
    zmena_grafiky { false }
  end

  factory :Ulice, class: Ulice do
    sequence(:kod) { |n| 130_000 + n }
    sequence(:nazev) { |n| "Ulice #{n}" }
    nespravny { false }
    id_trans_ruian { 1 }
    plati_od { 1.year.ago }
    nz_id_globalni { 1 }
    zmena_grafiky { false }
  end
end
