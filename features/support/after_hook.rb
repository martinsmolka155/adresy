# encoding: utf-8
# Created by: mlcoch  at 2013-02-20 11:12

After do
  #aby se e-maily neposílali
  #pro konkrétní feature lze zapnou v Kontextu krokem "A ActionMailer skutečně odesílá e-maily přes SMTP"
  ActionMailer::Base.delivery_method = :test

  #pokud jsme měnili datum pro Dněšek, tak vratime oprvdu dnesni
  begin
    Date.unstub(:today)
  rescue Exception => ex
    #jenom nechci aby to hazelo chyby, kdyz neni nic stubbed
  end

end
 