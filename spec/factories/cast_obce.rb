FactoryBot.define do
  factory :TypCastObce, class: Typ::CastObce do
    sequence(:kod) { |n| 400_000 + n }
    sequence(:nazev) { |n| "Cast obce #{n}" }
    nespravny { false }
    mluv_char_pad_2 { '' }
    mluv_char_pad_3 { '' }
    mluv_char_pad_4 { '' }
    mluv_char_pad_5 { '' }
    mluv_char_pad_6 { '' }
    mluv_char_pad_7 { '' }
    id_trans_ruian { 1 }
    zmena_grafiky { false }
    plati_od { 1.year.ago }
    nz_id_globalni { 1 }
    definicni_bod_x { 1 }
    definicni_bod_y { 1 }
  end

  factory :CastObce, class: CastObce do
    sequence(:kod) { |n| 400_000 + n }
    sequence(:nazev) { |n| "Cast obce #{n}" }
    nespravny { false }
    mluv_char_pad_2 { '' }
    mluv_char_pad_3 { '' }
    mluv_char_pad_4 { '' }
    mluv_char_pad_5 { '' }
    mluv_char_pad_6 { '' }
    mluv_char_pad_7 { '' }
    id_trans_ruian { 1 }
    zmena_grafiky { false }
    plati_od { 1.year.ago }
    nz_id_globalni { 1 }
    definicni_bod_x { 1 }
    definicni_bod_y { 1 }
  end
end
