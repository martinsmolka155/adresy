#encoding: utf-8
#language: cs
# ceske verze pro cucumber: cucumber --i18n cs

Požadavek:
  Jako kdokoliv
  chci mít možnost našeptávání adresy
  abych nezadával neexistující


  Kontext:
    Když jsem na úvodní stránce
    A pracuji s par. tabulkou "testovaci_parcela"

  @javascript @no-database-cleaner
  Scénář: Editace parcely - delší našeptávání parcely

    A zapíšu do par. položky "Číslo kat. ú." text "6395"
    Pak bych měl vidět 7 nabídek našeptávání parcel
    A poslední nabídka parcel by měla být "639583"

  @javascript @no-database-cleaner
  Scénář: Editace parcely - 2 pole
    A zapíšu do par. položky "Číslo kat. ú." text "678"

    Pak bych měl vidět 11 nabídek našeptávání parcel
    Pak poslední nabídka parcel by měla být "-- Klikni pro více --"

    Pokud kliknu na nabídku parcel "-- Klikni pro více --"
    Pak bych měl vidět 21 nabídek našeptávání parcel
    A poslední nabídka parcel by měla být "-- Klikni pro více --"

    Pokud kliknu na nabídku parcel "-- Klikni pro více --"
    Pak bych měl vidět 41 nabídek našeptávání parcel
    A poslední nabídka parcel by měla být "-- Klikni pro více --"

    Pokud kliknu na nabídku parcel "678333"
    Pak se mi do par. pole "Číslo kat. ú." zapíše "678333"
    A kurzor se přesune na pole číslo parcely "Číslo parcely"
    A parcela zčervená

    Pokud zapíšu do par. položky "Číslo parcely" text "2"
    Pak bych měl vidět 11 nabídek našeptávání parcel
    A poslední nabídka parcel by měla být "-- Klikni pro více --"

    Pokud kliknu na nabídku parcel "-- Klikni pro více --"
    Pak bych měl vidět 21 nabídek našeptávání parcel
    A poslední nabídka parcel by měla být "-- Klikni pro více --"

    Pokud kliknu na nabídku parcel "20/3"
    Pak se mi do par. pole "Číslo parcely" zapíše "20/3"
    A parcela zezelená
    A kód parcely bude nastaven na "2566211401"


  @javascript  @no-database-cleaner
  Scénář: Editace parcely - Hlubočky
    A zapíšu do par. položky "Číslo kat. ú." text "639"

    Pak bych měl vidět 11 nabídek našeptávání parcel
    Pak poslední nabídka parcel by měla být "-- Klikni pro více --"

    Pokud kliknu na nabídku parcel "-- Klikni pro více --"
    Pak bych měl vidět 21 nabídek našeptávání parcel
    A poslední nabídka parcel by měla být "-- Klikni pro více --"

    Pokud kliknu na nabídku parcel "-- Klikni pro více --"
    Pak bych měl vidět 41 nabídek našeptávání parcel
    A poslední nabídka parcel by měla být "-- Klikni pro více --"

    Pokud kliknu na nabídku parcel "639524"
    Pak se mi do par. pole "Číslo kat. ú." zapíše "639524"
    A kurzor se přesune na pole číslo parcely "Číslo parcely"
    A parcela zčervená

    Pokud zapíšu do par. položky "Číslo parcely" text "215"
    Pak bych měl vidět 11 nabídek našeptávání parcel
    A poslední nabídka parcel by měla být "-- Klikni pro více --"
  #  #pro "na " je přesně 10 nabídek, v druhém kole se ale už max počet který chceme nerovná počtu dodaných (10 vs 20)
    Pokud kliknu na nabídku parcel "-- Klikni pro více --"
    Pak bych měl vidět 11 nabídek našeptávání parcel
    A poslední nabídka parcel by měla být "2159"

    Pokud kliknu na nabídku parcel "2152"
    Pak se mi do par. pole "Číslo parcely" zapíše "2152"
    A parcela zezelená
    A kód parcely bude nastaven na "1885661805"

  @javascript  @no-database-cleaner
  Osnova scénáře: Nalezení parcely
    A zapíšu do par. položky "Číslo kat. ú." text "<cislo_input>"
    A kliknu <cislo_pocet>x na nabídku parcel "-- Klikni pro více --"
    Pokud kliknu na nabídku parcel "<cislo_selected_text>"
    Pak se mi do par. pole "Číslo kat. ú." zapíše "<cislo_selected_text>"
    A kurzor se přesune na pole číslo parcely "Číslo parcely"
    A parcela zčervená

    Pokud zapíšu do par. položky "Číslo parcely" text "<parcela_input>"
    A kliknu <parcela_pocet>x na nabídku parcel "-- Klikni pro více --"
    Pokud kliknu na nabídku parcel "<parcela_selected_text>"
    Pak se mi do par. pole "Číslo parcely" zapíše "<parcela_selected_text>"
    A parcela zezelená
    A kód parcely bude nastaven na "<vysledny_kod>"

  Příklady:
    | cislo_input | cislo_pocet | cislo_selected_text | parcela_input | parcela_pocet | parcela_selected_text | vysledny_kod |
    | 789         | 0           | 789054              | 6             | 0             | 60/1                  | 1173244808   |
#    | 768         | 1           | 768111              | 3             | 1             | 383/2                 | 1140920603   |
    | 768         | 0           | 768111              | 3             | 0             | 31/1                  | 1140673603   |
    | 674         | 0           | 674044              | 8             | 0             | 86/14                 | 1346732701   |
