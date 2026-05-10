class Typ::ZaniklyPrvek < Typ
  self.abstract_class = true

  def self.vytvor_objekt(object_data)
    klass_object = Nastaveni::Aktualizace::ZaniklePrvky.prevodnik[object_data[:typ_prvku_kod]].new
    klass_object.zanikly = true
    object_data[klass_object.class.primary_key] = object_data[:prvek_id]
    object_data.delete(:typ_prvku_kod)
    object_data.delete(:prvek_id)
    super(object_data, klass_object, true)
  end
end