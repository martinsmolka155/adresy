class Ruian < ApplicationRecord
  self.abstract_class = true

  #def self.get_subclass_if_exists(class_name)
  #  klass = self.const_get(class_name)
  #  return klass.is_a?(Class) && klass.superclass == self ? klass : nil
  #rescue NameError
  #  return nil
  #end

  def self.primary_key
    return :kod
  end

  def self.table_name
    return "rn_#{self.name.split("::").last.underscore}"
  end

  # Converts an AR relation or array into an array of attribute hashes.
  # Deduplicates rows by kod_ulice, merging nazev_casti_obce values.
  # size > 0 caps the result to that many entries.
  def self.udelej_pole_hashu(neco, size = 0)
    size = size.to_i
    vysledne_pole = []
    neco.each do |n|
      if n['kod_ulice'].present? && vysledne_pole.select { |p| p['kod_ulice'] == n['kod_ulice'] }.present?
        vysledne_pole.select { |p| p['kod_ulice'] == n['kod_ulice'] }[0]['nazev_casti_obce'] += "/#{n.attributes['nazev_casti_obce']}"
      else
        vysledne_pole << n.attributes
      end
      return vysledne_pole if size > 0 && vysledne_pole.size >= size
    end
    vysledne_pole
  end

end
