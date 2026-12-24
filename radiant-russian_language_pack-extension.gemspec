require_relative "lib/radiant-russian_language_pack-extension/version"

Gem::Specification.new do |spec|
  spec.name        = "radiant-russian_language_pack-extension"
  spec.version     = RadiantRussianLanguagePackExtension::VERSION
  spec.authors     = [ "Radiant CMS Dev Team", "Dean Satchell" ]
  spec.homepage    = "https://github.com/dsatch/radiant-russian_language_pack-extension"
  spec.summary     = "Russian language pack for Radiant CMS."
  spec.description = "Adds Russian translations to the Radiant CMS admin interface, on Rails 8."
  spec.license     = "MIT"

  spec.required_ruby_version = ">= 3.3"

  spec.metadata["homepage_uri"]    = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage

  spec.files = Dir.chdir(File.expand_path(__dir__)) do
    Dir["config/**/*", "lib/**/*", "LICENSE", "README.md"]
  end
end
