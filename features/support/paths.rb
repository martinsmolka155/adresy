#encoding: utf-8
#language: cs

module NavigationHelpers
  # Maps a name to a path. Used by the
  #
  #   When /^I go to (.+)$/ do |page_name|
  #
  # step definition in web_steps.rb
  #
  def path_to(page_name, objekt=nil)
    if  page_name == "úvodní stránce"
      root_path
    elsif (page_name == "přihlašovací stránce" || page_name == "přihlášení")
      login_path
    elsif (page_name == "admin stránce" || page_name == "admin stránku")
      admin_index_path
    elsif m=page_name.match(/přehledu? (.*)/) # melo by zachytit "přehled "Smlouvy" " i "přehledu smluv"
      case m[1]
        when "\"Žádosti\"", "žádostí"
          #puts("visiting Zadosti")
          zadosti_path
        when "\"Smlouvy\"", "smluv"
          smlouvy_path
        when "\"Klienti\"", "klientů"
          klienti_path
        when "\"Nemovitosti\"", "nemovitostí"
          nemovitosti_path
        when "\"Statistiky\"", "statistik"
          statistiky_path
        when "\"Uživatelé\"", "uživatelů"
          users_path
        when "\"Úhrady\"", "úhrad"
          uhrady_path

      end
    elsif m=page_name.match(/detailu? ([^\s]*)(?: (.*))?/) # melo by zachytit "detail smlouvy XXX" i "detailu smlouvy XXX"
      case m[1]
        when "žádosti"
          #puts("visiting Zadosti")

          zadost_path(m[2].blank? ? @zadost : Zadost.find(m[2]))
        when "smlouvy"
          smlouva_path(m[2].blank? ? @smlouva : Smlouva.find(m[2]))
        when "klienta"
          klient_path(m[2].blank? ? @klient : Klient.find(m[2]))
        when "nemovitosti"
          nemovitost_path(m[2].blank? ? @nemovitost : Nemovitost.find(m[2]))
        when "uživatele"
          user_path(m[2].blank? ? @user : Users.find_by_login(m[2]))
      end
    elsif m=page_name.match(/editaci ([^\s]*)(?: (.*))?/)
        case m[1]
          when "žádosti"
            edit_zadost_path(m[2].blank? ? @zadost : Zadost.find(m[2]))
          when "smlouvy"
            edit_smlouva_path(m[2].blank? ? @smlouva : Smlouva.find(m[2]))
          when "klienta"
            edit_klient_path(m[2].blank? ? @klient : Klient.find(m[2]))
          when "nemovitosti"
            edit_nemovitost_path(m[2].blank? ? @nemovitost : Nemovitost.find(m[2]))
          when "uživatele"
            edit_user_path(m[2].blank? ? @user : Users.find_by_login(m[2]))
        end
    elsif page_name == "denní výkaz"
      (objekt.blank? ? denni_vykaz_user_path(@user) : denni_vykaz_user_path(objekt))
    else
      raise "Can't find mapping from \"#{page_name}\" to a path.\n"
    end

#
#case page_name
#
#  when /the home\s?page/
#    '/'
#
#  when /the project page for "([^\"]*)"/
#    project_path(Project.find_by_name!($1))
#  # Add more mappings here.
#  # Here is an example that pulls values out of the Regexp:
#  #
#  #   when /^(.*)'s profile page$/i
#  #     user_profile_path(User.find_by_login($1))
#
#  else
#    begin
#      page_name =~ /the (.*) page/
#      path_components = $1.split(/\s+/)
#      self.send(path_components.push('path').join('_').to_sym)
#    rescue Object => e
#      raise "Can't find mapping from \"#{page_name}\" to a path.\n" +
#                "Now, go and add a mapping in #{__FILE__}"
#    end
#end
  end

  def current_path
    URI.parse(current_url).path
  end

end


World(NavigationHelpers)
