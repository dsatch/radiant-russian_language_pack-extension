require "radiant/extension"

module RadiantRussianLanguagePackExtension
  # The Russian language pack as a Radiant extension (Rails engine). Rails
  # adds its config/locales files to the translation path, so Radiant
  # offers Русский as a language for the admin interface.
  class Engine < Rails::Engine
    include Radiant::Extension

    extension_name "Russian Language Pack"
    description    "Provides a Russian translation for the Radiant admin interface"
    version        RadiantRussianLanguagePackExtension::VERSION
    url            "https://github.com/dsatch/radiant-russian_language_pack-extension"
  end
end
