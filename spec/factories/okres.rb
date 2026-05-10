FactoryBot.define do
  factory :TypOkres, class: Typ::Okres do
    sequence(:kod) { |n| 3_000 + n }
    sequence(:nazev) { |n| "Okres #{n}" }
    nespravny { false }
    id_trans_ruian { 1 }
    nuts_lau { 'nutsla' }
    plati_od { 1.year.ago }
    nz_id_globalni { 1 }
    zmena_grafiky { false }
    definicni_bod_x { 1 }
    definicni_bod_y { 1 }
    # belongs_to :kraj is required in Rails 8 — supply kraj_kod directly
    kraj_kod { create(:TypKraj).kod }
  end

  factory :Okres, class: Okres do
    sequence(:kod) { |n| 3_000 + n }
    sequence(:nazev) { |n| "Okres #{n}" }
    nespravny { false }
    id_trans_ruian { 1 }
    nuts_lau { 'nutsla' }
    plati_od { 1.year.ago }
    nz_id_globalni { 1 }
    zmena_grafiky { false }
    definicni_bod_x { 1 }
    definicni_bod_y { 1 }
  end
end
