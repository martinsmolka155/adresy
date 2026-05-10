Based on answers for http://stackoverflow.com/questions/4867598/rails-3-scaffold-and-i18n

Put this "templates" directory to /lib and your scaffold will generate i18n ready templates (this file should be /lib/templates/README.txt.
Just translate scaffold.en.yml file and put it into your /config/locale directory.
For each model you have to create translation file with ActiveRecord keys (see box.en.rb).

The ActiveRecord error messages can/should be translated globally 
(see error_messages.en.yml; part of original https://github.com/svenfuchs/rails-i18n/blob/master/rails/locale/en.yml).
You can then overwrite/personalize them for each model (see box.en.rb ).