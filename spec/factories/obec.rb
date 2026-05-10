FactoryBot.define do
  factory :TypObec, class: Typ::Obec do
    sequence(:kod) { |n| 500_000 + n }
    sequence(:nazev) { |n| "Obec #{n}" }
    nespravny { false }
    mluv_char_pad_2 { '' }
    mluv_char_pad_3 { '' }
    mluv_char_pad_4 { '' }
    mluv_char_pad_5 { '' }
    mluv_char_pad_6 { '' }
    mluv_char_pad_7 { '' }
    zmena_grafiky { false }
    cleneni_sm_rozsah_kod { 1 }
    cleneni_sm_typ_kod { 1 }
    status_kod { 1 }
    vlajka_text { 'vlajka text' }
    znak_text { 'znak text' }
    id_trans_ruian { 1 }
    plati_od { 1.year.ago }
    nz_id_globalni { 1 }
    definicni_bod_x { 1 }
    definicni_bod_y { 1 }
    # belongs_to :okres is required in Rails 8 — supply okres_kod automatically
    okres_kod { create(:TypOkres).kod }
  end

  factory :Obec, class: Obec do
    sequence(:kod) { |n| 500_000 + n }
    sequence(:nazev) { |n| "Obec #{n}" }
    nespravny { false }
    mluv_char_pad_2 { '' }
    mluv_char_pad_3 { '' }
    mluv_char_pad_4 { '' }
    mluv_char_pad_5 { '' }
    mluv_char_pad_6 { '' }
    mluv_char_pad_7 { '' }
    zmena_grafiky { false }
    cleneni_sm_rozsah_kod { 1 }
    cleneni_sm_typ_kod { 1 }
    status_kod { 1 }
    vlajka_text { 'vlajka text' }
    znak_text { 'znak text' }
    id_trans_ruian { 1 }
    plati_od { 1.year.ago }
    nz_id_globalni { 1 }
    definicni_bod_x { 1 }
    definicni_bod_y { 1 }
  end
end
