#encoding: utf-8
#language: cs
# ceske verze pro cucumber: cucumber --i18n cs
# Created by: mlcoch  at 2013-04-30 8:46

Požadavek:
  Jako kdokoliv
  chci mít možnost našeptávání adresy
  abych nezadával neexistující


  Kontext:
  #uzivatel musí být přihlášen
  #    Když jsem přihlášen jako "uverovy_pracovnik" pro firmu "smart_hypo"
    Když jsem na úvodní stránce
    A pracuji s adr. tabulkou "testovaci_adresa"

#Protoze z duvodu cache fungoval spatne druhy test (" 3 pole" :: na pocet nabidek u pole obec)
# musel jsem pro selenium vypnout kesovani (viz. support/selenium_setup.rb
#Pokud jsem poustel kazdy scenar samostatne, pak byly nabidky OK (11 a 3)
#Když jsem ale spustil celou feature, tak druhy test mel misto 3 nabidek 11 polozek.

  @javascript @no-database-cleaner
  Scénář: Editace adresy nemovitosti - 2 pole
    A zapíšu do adr. položky "Obec" text "Prah"

    Pak bych měl vidět 11 nabídek našeptávání
    A poslední nabídka by měla být "-- Klikni pro více --"

    Pokud kliknu na nabídku "-- Klikni pro více --"
    Pak bych měl vidět 21 nabídek našeptávání
    A poslední nabídka by měla být "-- Klikni pro více --"

    Pokud kliknu na nabídku "Praha, Háje [Hlavní město Praha], 14900"
    Pak se mi do adr. pole "Obec" zapíše "Praha, Háje [Hlavní město Praha], 14900"
    A kurzor se přesune na pole "ČP/ČO"
    A adresa zčervená

    Pokud zapíšu do adr. položky "ČP/ČO" text "6"
    Pak bych měl vidět 11 nabídek našeptávání
    A poslední nabídka by měla být "-- Klikni pro více --"

    Pokud kliknu na nabídku "-- Klikni pro více --"
    Pak bych měl vidět 21 nabídek našeptávání
    A poslední nabídka by měla být "-- Klikni pro více --"

    Pokud kliknu na nabídku "-- Klikni pro více --"
    Pak bych měl vidět 41 nabídek našeptávání
    A poslední nabídka by měla být "-- Klikni pro více --"

    Pokud kliknu na nabídku "-- Klikni pro více --"
    Pak bych měl vidět 81 nabídek našeptávání
    A poslední nabídka by měla být "-- Klikni pro více --"

    Pokud kliknu na nabídku "547/6 [ulice: Horčičkova]"
    Pak se mi do adr. pole "ČP/ČO" zapíše "547/6 [ulice: Horčičkova]"
    A adresa zezelená
    A kód adresy bude nastaven na "21818843"


  @javascript  @no-database-cleaner
  Scénář: Editace adresy nemovitosti - 3 pole Prostějov
    A zapíšu do adr. položky "Obec" text "prostějov"
  #A ukaž mi stránku

    Pak bych měl vidět 11 nabídek našeptávání
    A poslední nabídka by měla být "-- Klikni pro více --"

    Pokud kliknu na nabídku "Prostějov, [Prostějov],"
    Pak se mi do adr. pole "Obec" zapíše "Prostějov, [Prostějov],"
    A kurzor se přesune na pole "Ulice"
    A adresa zčervená

    Pokud zapíšu do adr. položky "Ulice" text "na "
    Pak bych měl vidět 8 nabídek našeptávání
    A poslední nabídka by měla být "Prostějov, Na výsluní"

#    Pokud kliknu na nabídku "-- Klikni pro více --"
#  #pro "na " je přesně 10 nabídek, v druhém kole se ale už max počet který chceme nerovná počtu dodaných (10 vs 20)
#    Pak bych měl vidět 10 nabídek našeptávání
#    A poslední nabídka by neměla být "-- Klikni pro více --"

    Pokud kliknu na nabídku "Prostějov, Na hrázi"
    Pak se mi do adr. pole "Ulice" zapíše "Prostějov, Na hrázi"
    A kurzor se přesune na pole "ČP/ČO"

    Pokud zapíšu do adr. položky "ČP/ČO" text "6"
    Pak bych měl vidět 1 nabídku našeptávání
    A poslední nabídka by měla být "1015/6 [ulice: Na hrázi]"

    Pokud kliknu na nabídku "1015/6 [ulice: Na hrázi]"
    Pak se mi do adr. pole "ČP/ČO" zapíše "1015/6 [ulice: Na hrázi]"
    A adresa zezelená
    A kód adresy bude nastaven na "24815926"

  @javascript @no-database-cleaner
  Scénář: Editace adresy nemovitosti - 3 pole Jeseník
    A zapíšu do adr. položky "Obec" text "Jeseník"
    Pak bych měl vidět 11 nabídky našeptávání
    A poslední nabídka by měla být "-- Klikni pro více --"

    Pokud kliknu na nabídku "Jeseník, [Jeseník],"
    Pak se mi do adr. pole "Obec" zapíše "Jeseník, [Jeseník],"
    A kurzor se přesune na pole "Ulice"
    A adresa zčervená

    Pokud zapíšu do adr. položky "Ulice" text "na ú"
    A zapíšu do adr. položky "Ulice" text "na ú"
    Pak bych měl vidět 1 nabídek našeptávání
    A poslední nabídka by neměla být "-- Klikni pro více --"

    Pokud kliknu na nabídku "Jeseník, Na Úbočí"
    Pak se mi do adr. pole "Ulice" zapíše "Jeseník, Na Úbočí"
    A kurzor se přesune na pole "ČP/ČO"

    Pokud zapíšu do adr. položky "ČP/ČO" text "15"
    A počkám 1 sekund.
    A zapíšu do adr. položky "ČP/ČO" text "15"
   #tady to nekdy posle autocompletert "15" a hned na to "1", prot pak neni 1 nabidka, ale 11
    #dokud nebude časovaný našeptávač, nemá smysl: A počkám 10 sekund
    Pak bych měl vidět 1 nabídku našeptávání
    A poslední nabídka by měla být "452/15 [ulice: Na Úbočí]"

    Pokud kliknu na nabídku "452/15 [ulice: Na Úbočí]"
    Pak se mi do adr. pole "ČP/ČO" zapíše "452/15 [ulice: Na Úbočí]"
    A adresa zezelená
    A kód adresy bude nastaven na "5888565"

  @javascript @no-database-cleaner
  Scénář: Editace adresy nemovitosti - delší našeptávání u obce
    A zapíšu do adr. položky "Obec" text "Praha, Háj"

    Pak bych měl vidět 2 nabídek našeptávání
    A poslední nabídka by měla být "Praha, Hájek u Uhříněvsi [Hlavní město Praha], 10400"

  @javascript  @no-database-cleaner
  Osnova scénáře: Nalezení konkrétní adresy (2 kroky)
    A zapíšu do adr. položky "Obec" text "<obec_input>"
    A kliknu <obec_kpv_pocet>x na nabídku "-- Klikni pro více --"
    Pokud kliknu na nabídku "<obec_selected_text>"
    Pak se mi do adr. pole "Obec" zapíše "<obec_selected_text>"
    A kurzor se přesune na pole "ČP/ČO"
    A adresa zčervená

    Pokud zapíšu do adr. položky "ČP/ČO" text "<cislo_input>"
    A kliknu <cislo_kpv_pocet>x na nabídku "-- Klikni pro více --"
    Pokud kliknu na nabídku "<cislo_selected_text>"
    Pak se mi do adr. pole "ČP/ČO" zapíše "<cislo_selected_text>"
    A adresa zezelená
    A kód adresy bude nastaven na "<vysledny_kod>"

  Příklady:
    | obec_input | obec_kpv_pocet | obec_selected_text                                  | cislo_input | cislo_kpv_pocet | cislo_selected_text       | vysledny_kod |
    | Prah       | 1              | Praha, Háje [Hlavní město Praha], 14900             | 6           | 3               | 547/6 [ulice: Horčičkova] | 21818843     |
#Tady to uz jaksi neplati    | Blansko    | 0              | Blansko, Blansko [Blansko], 38241,51243,53862,67801 | 27e         | 0               | 27e                       | 15243991     |
    | Blansko    | 0              | Blansko, Olešná [Blansko], 67801                    | 27          | 0               | 27e                       | 15206858     |


  @javascript @no-database-cleaner
  Osnova scénáře: Nalezení konkrétní adresy (3 kroky)
    A zapíšu do adr. položky "Obec" text "<obec_input>"
    A kliknu <obec_kpv_pocet>x na nabídku "-- Klikni pro více --"
    Pokud kliknu na nabídku "<obec_selected_text>"
    Pak se mi do adr. pole "Obec" zapíše "<obec_selected_text>"
    A kurzor se přesune na pole "Ulice"
    A adresa zčervená

    Pokud zapíšu do adr. položky "Ulice" text "<ulice_input>"
    A kliknu <ulice_kpv_pocet>x na nabídku "-- Klikni pro více --"
    Pokud kliknu na nabídku "<ulice_selected_text>"
    Pak se mi do adr. pole "Ulice" zapíše "<ulice_selected_text>"

    Pokud zapíšu do adr. položky "ČP/ČO" text "<cislo_input>"
    A kliknu <cislo_kpv_pocet>x na nabídku "-- Klikni pro více --"
    Pokud kliknu na nabídku "<cislo_selected_text>"
    Pak se mi do adr. pole "ČP/ČO" zapíše "<cislo_selected_text>"
    A adresa zezelená
    A kód adresy bude nastaven na "<vysledny_kod>"

  Příklady:
    | obec_input | obec_kpv_pocet | obec_selected_text   | ulice_input | ulice_kpv_pocet | ulice_selected_text | cislo_input | cislo_kpv_pocet | cislo_selected_text      | vysledny_kod |
    | Jeseník    | 0              | Jeseník, [Jeseník],  | Na ú        | 0               | Jeseník, Na Úbočí   | 15          | 0               | 452/15 [ulice: Na Úbočí] | 5888565      |
    