#encoding: utf-8
#language: cs

When /^manažer přiřazený (žádosti|smlouvě) (ne)?má emailovou adresu$/ do   |zadost_smlouva, nema|
  if zadost_smlouva == "žádosti"
      puts("hledam manazera u žádosti")
      obj = @zadost
    else
      puts("hledam manazera u smlouvy")
      obj =@smlouva
    end

    @manazer = obj.prirazeny_manazer # abych mohl pripojit k zadosti/smlouve manazera podle potreby a pak se na nej ptat

    if nema
      unless @manazer.email.blank?
        @manazer.email=""
        @manazer.save!
      end
      assert @manazer.email.blank?, "manazer NEma mit adresu, ale ma ji"
    else
      if @manazer.email.blank?
        @manazer.email="testovaci.uzivatel@example.com" #TODO: UDELAT JAKO KONSTANTU (factories)
        @manazer.save!
      end
      assert !@manazer.email.blank?, "manazer ma mit adresu, ale NEma ji"
    end
end