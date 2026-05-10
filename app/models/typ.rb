class Typ < ApplicationRecord
  self.abstract_class = true
  after_initialize :init, :default_values
  attr_accessor :deletes, :inserts, :object_data, :zanikly
  cattr_accessor :ilist

  private
  # nahrada konstruktoru, neni pouzito initialize protoze AR pri vytvareni objektu z databaze nevola tuto metodu
  def init
    @deletes ||= Array.new
    @inserts ||= Array.new
    @zanikly ||= false
  end

  public
  def self.get_subclass_if_exists(class_name)
    klass = self.const_get(class_name)
    return klass.is_a?(Class) && klass.superclass == self ? klass : nil
  rescue NameError
    return nil
  end

  def self.primary_key
    return 'kod'
  end

  def self.table_name
    return "rn_#{self.name.split('::').last.underscore}"
  end

  def self.ignore_list
    Typ.ilist = Nastaveni::Aktualizace.ignore_list if Typ.ilist.nil?
    return Typ.ilist
  end

  def self.xml_to_hash(node)
    h = Hash.new
    if node.nodes.nil?
      return nil
    elsif node.text.nil?
      unless node.nodes.nil?
        node.nodes.each { |child|
          next if child.kind_of?(Ox::Comment)
          node_value = xml_to_hash(child)
          node_name = child.name.split(':').last.underscore.to_sym
          if h[node_name].nil?
            h[node_name] = node_value
          elsif h[node_name].kind_of?(Array)
            h[node_name] << node_value
          else
            h[node_name] = [h[node_name], node_value]
          end
        }
      end
    else
      return node.text
    end
    return h
  end

  def self.vytvor_objekt(object_data, object = self.new, nahradit = true)
    if object.class.superclass != Typ
      raise 'instance musi byt potomkem tridy Typ'
    end

    object.object_data = object_data
    object.napln_objekt(nahradit)
    return object
  end

  def napln_objekt(nahradit)
    self.object_data.each { |k, v|
      self.prirad_hodnotu(k, v)
    }
    self.zaverecny_zpracovani

    if nahradit
      q = self.class.delete_dependency(self.object_data[self.class.primary_key])
      self.deletes += q unless q.blank?
    end

    self.inserts << (self.zanikly ? self.to_delete_self_sql : self.to_insert_sql)

    return nil
  end

  def prirad_hodnotu(metoda, hodnota)
    metoda = "#{metoda.to_s}=".to_sym
    if self.class.public_instance_methods.include?(metoda)
      self.send(metoda, hodnota)
    elsif !Typ.ignore_list['global'].include?(metoda) && (!Typ.ignore_list.key?(self.class.name) || !Typ.ignore_list[self.class.name].include?(metoda))
      begin
        self.send(metoda, hodnota) # raises NoMethodError for unknown XML attributes
      rescue NoMethodError => e
        Rails.logger.warn("Typ#prirad_hodnotu: #{e.class}: #{e.message} (metoda: #{metoda})")
      end
    end
  end

  # vytvoreni defaultnich hodnot, pokud nejsou v rozdilovem souboru definovany
  def default_values
    # resi si potomci
  end

  # smaze navaznosti
  def self.delete_dependency(id)
    # resi si potomci
  end

  # nejaky zpracovani nutny tesne pred ulozenim objektu
  def zaverecny_zpracovani
    # zatim nevyuzito
  end

  def to_delete_self_sql
    pk_value = self[self.class.primary_key.to_sym].to_i
    ZrusenyPrvek.create(typ_prvku: self.class.to_s, id_prvku: pk_value, datum_zruseni: Date.today)
    return "DELETE FROM `#{self.class.table_name}` WHERE `#{self.class.primary_key}` = #{pk_value}"
  end

  def to_insert_sql
    columns = Array.new
    self.attribute_names.each { |attribute|
      columns << [attribute, ActiveRecord::Base.connection.quote(self[attribute.to_sym])]
    }

    return "REPLACE INTO `#{self.class.table_name}` SET `#{columns.collect { |c| c.join('` = ') }.join(', `')}"
  end

  def attribute_defined?(method)
    return (self.attribute_names.collect { |i| i.to_sym }).include?(method)
  end

  # =========================================================================================
  # globalni aliasy/prevodniky, jak uplny tak jen pro nektery modely
  # =========================================================================================

  def id_transakce=(object)
    self.prirad_hodnotu(:id_trans_ruian, object)
  end

  def mluvnicke_charakteristiky=(object)
    object.each { |k, v|
      k = "mluv_char_pad_#{k.to_s.gsub(/[^0-9]/, '')}".to_sym
      self.prirad_hodnotu(k, v)
    }
  end

  def globalni_id_navrhu_zmeny=(object)
    self.prirad_hodnotu(:nz_id_globalni, object)
  end

  def nespravny=(object)
    self[:nespravny] = (object == Nastaveni::Aktualizace::Xml.true) if self.attribute_defined?(:nespravny)
  end

  def zmena_grafiky=(object)
    self[:zmena_grafiky] = (object == Nastaveni::Aktualizace::Xml.true) if self.attribute_defined?(:zmena_grafiky)
  end

  # pro zjisteni definicniho bodu
  def geometrie=(object)
    if self.attribute_defined?(:definicni_bod_x) && self.attribute_defined?(:definicni_bod_y) && !object[:definicni_bod].nil?
      self.definicni_bod = (object[:definicni_bod].key?(:multi_point) ? object[:definicni_bod][:multi_point][:point_members] : object[:definicni_bod])
    end
  end

  def definicni_bod=(object)
    return if object.blank?
    p = (object[:point].kind_of?(Array) ? object[:point][0] : object[:point])
    y, x = p[:pos].split
    self[:definicni_bod_x] = x
    self[:definicni_bod_y] = y
  end
end
