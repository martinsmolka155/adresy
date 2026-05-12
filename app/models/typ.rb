class Typ < ApplicationRecord
  self.abstract_class = true
  after_initialize :init, :default_values
  attr_accessor :deletes, :inserts, :object_data, :zanikly

  cattr_accessor :ilist

  private

  # nahrada konstruktoru, neni pouzito initialize protoze AR pri vytvareni objektu z databaze nevola tuto metodu
  def init
    @deletes ||= []
    @inserts ||= []
    @zanikly ||= false
  end

  public

  def self.get_subclass_if_exists(class_name)
    klass = const_get(class_name)
    klass.is_a?(Class) && klass.superclass == self ? klass : nil
  rescue NameError
    nil
  end

  def self.primary_key
    'kod'
  end

  def self.table_name
    "rn_#{name.split('::').last.underscore}"
  end

  def self.ignore_list
    Typ.ilist = Nastaveni::Aktualizace.ignore_list if Typ.ilist.nil?
    Typ.ilist
  end

  def self.xml_to_hash(node)
    h = {}
    if node.nodes.nil?
      return nil
    elsif node.text.nil?
      unless node.nodes.nil?
        node.nodes.each do |child|
          next if child.is_a?(Ox::Comment)

          node_value = xml_to_hash(child)
          node_name = child.name.split(':').last.underscore.to_sym
          if h[node_name].nil?
            h[node_name] = node_value
          elsif h[node_name].is_a?(Array)
            h[node_name] << node_value
          else
            h[node_name] = [h[node_name], node_value]
          end
        end
      end
    else
      return node.text
    end

    h
  end

  def self.vytvor_objekt(object_data, object = new, nahradit = true)
    raise 'instance musi byt potomkem tridy Typ' if object.class.superclass != Typ

    object.object_data = object_data
    object.napln_objekt(nahradit)
    object
  end

  def napln_objekt(nahradit)
    object_data.each do |k, v|
      prirad_hodnotu(k, v)
    end
    zaverecny_zpracovani

    if nahradit
      q = self.class.delete_dependency(object_data[self.class.primary_key])
      self.deletes += q unless q.blank?
    end

    inserts << (zanikly ? to_delete_self_sql : to_insert_row)

    nil
  end

  def prirad_hodnotu(metoda, hodnota)
    metoda = "#{metoda}=".to_sym
    if self.class.public_instance_methods.include?(metoda)
      send(metoda, hodnota)
    elsif !Typ.ignore_list['global'].include?(metoda) && (!Typ.ignore_list.key?(self.class.name) || !Typ.ignore_list[self.class.name].include?(metoda))
      begin
        send(metoda, hodnota) # raises NoMethodError for unknown XML attributes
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
    "DELETE FROM `#{self.class.table_name}` WHERE `#{self.class.primary_key}` = #{pk_value}"
  end

  # Returns a struct describing one row to be inserted/replaced.
  # Used by spust_dotazy to build batched multi-row REPLACE INTO statements.
  # Format: { table: String, columns: [String], quoted_values: [String] }
  def to_insert_row
    cols = []
    vals = []
    attribute_names.each do |attribute|
      cols << attribute
      vals << ActiveRecord::Base.connection.quote(self[attribute.to_sym])
    end
    { table: self.class.table_name, columns: cols, quoted_values: vals }
  end

  # Kept for backward compatibility and dry_run logging; not used in the main batch path.
  def to_insert_sql
    row = to_insert_row
    col_list = row[:columns].map { |c| "`#{c}`" }.join(', ')
    val_list = row[:quoted_values].join(', ')
    "REPLACE INTO `#{row[:table]}` (#{col_list}) VALUES (#{val_list})"
  end

  def attribute_defined?(method)
    attribute_names.collect { |i| i.to_sym }.include?(method)
  end

  # =========================================================================================
  # globalni aliasy/prevodniky, jak uplny tak jen pro nektery modely
  # =========================================================================================

  def id_transakce=(object)
    prirad_hodnotu(:id_trans_ruian, object)
  end

  def mluvnicke_charakteristiky=(object)
    object.each do |k, v|
      k = "mluv_char_pad_#{k.to_s.gsub(/[^0-9]/, '')}".to_sym
      prirad_hodnotu(k, v)
    end
  end

  def globalni_id_navrhu_zmeny=(object)
    prirad_hodnotu(:nz_id_globalni, object)
  end

  def nespravny=(object)
    self[:nespravny] = (object == Nastaveni::Aktualizace::Xml.true) if attribute_defined?(:nespravny)
  end

  def zmena_grafiky=(object)
    self[:zmena_grafiky] = (object == Nastaveni::Aktualizace::Xml.true) if attribute_defined?(:zmena_grafiky)
  end

  # pro zjisteni definicniho bodu
  def geometrie=(object)
    if attribute_defined?(:definicni_bod_x) && attribute_defined?(:definicni_bod_y) && !object[:definicni_bod].nil?
      self.definicni_bod = (object[:definicni_bod].key?(:multi_point) ? object[:definicni_bod][:multi_point][:point_members] : object[:definicni_bod])
    end
  end

  def definicni_bod=(object)
    return if object.blank?

    p = (object[:point].is_a?(Array) ? object[:point][0] : object[:point])
    y, x = p[:pos].split
    self[:definicni_bod_x] = x
    self[:definicni_bod_y] = y
  end
end
