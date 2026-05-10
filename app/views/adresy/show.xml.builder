xml.instruct! # for the <?xml version="1.0" encoding="UTF-8"?> line
if @adresa.errors.blank?
  xml.adresa do # xml.foo creates foo element
    for att in Adresa::ATRIBUTY
      xml.tag!(att, @adresa.send(att)) # you're inside a block so xml.bar will create <foo><bar/></foo> elements
    end
  end
else #nevraci se adresa, ale chyby
  xml.errors do
    for err in @adresa.errors
      xml.error err
    end
  end
end
