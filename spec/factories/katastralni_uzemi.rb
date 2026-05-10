FactoryBot.define do
  factory :TypKatastralniUzemi, class: Typ::KatastralniUzemi do
    sequence(:kod) { |n| 600_000 + n }
    sequence(:nazev) { |n| "Katastr #{n}" }
    nespravny { false }
    ma_dkm { false }
    mluv_char_pad_2 { '' }
    mluv_char_pad_3 { '' }
    mluv_char_pad_4 { '' }
    mluv_char_pad_5 { '' }
    mluv_char_pad_6 { '' }
    mluv_char_pad_7 { '' }
    plati_od { 1.year.ago }
    nz_id_globalni { 1 }
    id_trans_ruian { 1 }
    definicni_bod_x { 1 }
    definicni_bod_y { 1 }
  end

  factory :KatastralniUzemi, class: KatastralniUzemi do
    sequence(:kod) { |n| 600_000 + n }
    sequence(:nazev) { |n| "Katastr #{n}" }
    nespravny { false }
    ma_dkm { false }
    mluv_char_pad_2 { '' }
    mluv_char_pad_3 { '' }
    mluv_char_pad_4 { '' }
    mluv_char_pad_5 { '' }
    mluv_char_pad_6 { '' }
    mluv_char_pad_7 { '' }
    plati_od { 1.year.ago }
    nz_id_globalni { 1 }
    id_trans_ruian { 1 }
    definicni_bod_x { 1 }
    definicni_bod_y { 1 }
  end
end
