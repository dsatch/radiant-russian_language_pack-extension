# Russian language pack for Radiant

The Russian translation of the Radiant CMS admin interface, for Radiant on Rails 8. With it installed, Русский is one of the languages a user can choose in their preferences, and the site's default language can be set to it.

## Installing

Add the gem to the site's Gemfile and run `bundle install`:

```ruby
gem "radiant-russian_language_pack-extension", github: "dsatch/radiant-russian_language_pack-extension", branch: "rails8"
```

There's nothing else to do: Rails adds the pack's translations when the site starts. Words the pack doesn't translate are shown in English, as Radiant's `rails8` branch falls back to English.

## Keeping it up to date

Radiant's `radiant:i18n:sync` task brings the pack into line with Radiant's English: words Radiant has added are added in English, ready to translate, and words it no longer uses are removed. Run it in a site with the pack installed from a checkout (`bundle config set --local local.radiant-russian_language_pack-extension <path to the checkout>`), since it writes to the pack's files:

```sh
bin/rake radiant:i18n:sync
```

## The port

This is the Radiant 1 extension, ported to Rails 8 as a Rails engine. The old extension and its translation files are in `legacy/`. The translations are unchanged, except for what today's Rails can't read (see `test/support/old_files.rb`):

- Rails 2's placeholders, such as `{{pages}}`, are written as today's `%{pages}`, so Rails fills them in.

The tests check that, that Radiant offers the language, and that the admin interface is shown in it: `bundle exec rake`.

## Acknowledgements

The original was part of Radiant CMS, by John W. Long, Sean Cribbs and the Radiant team, and moved out of it in 2010 by Jim Gay. Denis Pankratov, ram and Ivan Garmatenko worked on the translation after that. Rails 8 version by Dean Satchell.

## Licence

MIT. See [LICENSE](LICENSE).
