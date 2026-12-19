require "test_helper"
require "support/old_files"

# The Russian language pack in Radiant: its files are the old pack's, read
# by today's YAML (see OldFiles), Radiant offers the language, and the
# admin interface is shown in it.
class LanguagePackTest < ActionDispatch::IntegrationTest
  LOCALES = File.expand_path("../config/locales", __dir__)
  LEGACY = File.expand_path("../legacy/config/locales", __dir__)
  FILES = %w[ru.yml ru_available_tags.yml].freeze

  def translations(file = "ru.yml")
    YAML.load_file(File.join(LOCALES, file), permitted_classes: [Symbol])["ru"]
  end

  test "the files are the old pack's, as today's YAML reads them" do
    FILES.each do |file|
      assert_equal OldFiles.text(File.join(LEGACY, file)), File.read(File.join(LOCALES, file), encoding: "UTF-8"), file
    end
  end

  test "the files load, with the tag help under desc" do
    assert_equal "Русский", translations["this_file_language"]
    assert_kind_of Hash, translations("ru_available_tags.yml")["desc"]
    assert_operator translations("ru_available_tags.yml")["desc"].size, :>, 40
  end

  test "placeholders are filled in" do
    flat = ->(hash, path = nil) { hash.flat_map { |k, v| v.is_a?(Hash) ? flat.(v, [path, k].compact.join(".")) : [[[path, k].compact.join("."), v]] } }
    with_placeholders = flat.(translations).select { |_, v| v.is_a?(String) && v.include?("%{") }
    assert_operator with_placeholders.size, :>=, 5
    with_placeholders.each do |key, value|
      names = value.scan(/%\{(\w+)\}/).flatten.to_h { [_1.to_sym, "<#{_1}>"] }
      shown = I18n.t(key, locale: :ru, **names)
      names.each_value { |filled| assert_includes shown, filled, key }
    end
    assert_no_match(/\{\{/, File.read(File.join(LOCALES, "ru.yml"), encoding: "UTF-8"))
  end

  test "Radiant offers the language" do
    assert_includes Radiant::AvailableLocales.locales, ["Русский", "ru"]
    assert_includes I18n.load_path.map(&:to_s), File.join(LOCALES, "ru.yml")
  end

  test "the admin interface is shown in the language a user chooses" do
    User.create!(name: "Admin", login: "admin", email: "admin@example.org", password: "password",
                 password_confirmation: "password", admin: true, locale: "ru")
    layout = Layout.create!(name: "Plain", content: "<r:content />")
    Page.create!(title: "Home", slug: "/", breadcrumb: "Home", status_id: Status[:published].id, layout:)
    post "/admin/login", params: { username_or_email: "admin", password: "password" }
    follow_redirect!
    get "/admin/pages"
    assert_response :success
    headers = %w[name status actions].to_h { [_1, css_select("thead th.#{_1}").text.strip] }
    assert_equal translations.values_at("page", "status", "modify"), headers.values_at("name", "status", "actions")
    english = I18n.with_locale(:en) { %w[page status modify].map { I18n.t(_1) } }
    refute_equal english, headers.values_at("name", "status", "actions"), "shown in Russian, not English"
  end
end
