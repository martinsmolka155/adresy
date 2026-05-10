FactoryBot.define do
  factory :TypAdresniMisto, class: Typ::AdresniMisto do
    sequence(:kod) { |n| 20_000_000 + n }
    nespravny { false }
    adrp_psc { 12345 }
    cislo_domovni { 1 }
    cislo_orientacni_hodnota { 1 }
    cislo_orientacni_pismeno { '' }
    id_trans_ruian { 1 }
    plati_od { 1.year.ago }
    nz_id_globalni { 1 }
    definicni_bod_x { 1 }
    definicni_bod_y { 1 }
  end

  factory :AdresniMisto, class: AdresniMisto do
    sequence(:kod) { |n| 20_000_000 + n }
    nespravny { false }
    adrp_psc { 12345 }
    cislo_domovni { 1 }
    cislo_orientacni_hodnota { 1 }
    cislo_orientacni_pismeno { '' }
    id_trans_ruian { 1 }
    plati_od { 1.year.ago }
    nz_id_globalni { 1 }
    definicni_bod_x { 1 }
    definicni_bod_y { 1 }
  end
end
