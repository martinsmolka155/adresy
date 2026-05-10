FactoryBot.define do
  factory :TypParcela, class: Typ::Parcela do
    sequence(:id) { |n| 70_000_000 + n }
    nespravny { false }
    druh_pozemku_kod { 2 }
    druh_cislovani_kod { 1 }
    kmenove_cislo { 100 }
    poddeleni_cisla { nil }
    vymera_parcely { 1000 }
    id_trans_ruian { 1 }
    plati_od { 1.year.ago }
  end

  factory :Parcela, class: Parcela do
    sequence(:id) { |n| 70_000_000 + n }
    nespravny { false }
    druh_pozemku_kod { 2 }
    druh_cislovani_kod { 1 }
    kmenove_cislo { 100 }
    poddeleni_cisla { nil }
    vymera_parcely { 1000 }
    id_trans_ruian { 1 }
    plati_od { 1.year.ago }
  end
end
