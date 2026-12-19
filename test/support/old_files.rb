# The old translation files, as today's Rails reads them. Rails 2's
# placeholders, such as {{pages}}, which Rails 3 and later show as they
# are, are written as today's, %{pages} (as the Dutch pack already has
# them). Otherwise a file that loads is kept as it is. In one that
# doesn't (French, Japanese and Italian), two changes are made:
# - a date order written as a list in brackets of symbols, such as
#   [:day, :month, :year], which Ruby's YAML no longer reads, is written
#   one item to a line, as Radiant's English writes it;
# - a tag's help whose text has a line starting with "# " (a Textile
#   list item) is put in double quotes, as the Japanese and Dutch packs
#   already have it: unquoted, today's YAML takes the line for a comment
#   and fails on the next.
require "yaml"

module OldFiles
  PLACEHOLDER = /\{\{(\w+)\}\}/
  ORDER = /^([ \t]*)order: \[[ \t]*(.*?)[ \t]*\][ \t]*$/

  def self.text(path)
    text = File.read(path, encoding: "UTF-8").gsub(PLACEHOLDER) { "%{#{Regexp.last_match(1)}}" }
    return text if loads?(text)

    text = text.gsub(ORDER) do
      indent = Regexp.last_match(1)
      items = Regexp.last_match(2).split(/\s*,\s*/).map { |item| "#{indent}  - #{item}" }
      "#{indent}order:\n#{items.join("\n")}"
    end
    quote_commented_entries(text)
  end

  def self.loads?(text)
    YAML.safe_load(text, permitted_classes: [Symbol])
    true
  rescue Psych::SyntaxError
    false
  end

  # Each entry under desc: is a key line ("    name:") and the lines
  # indented below it.
  def self.quote_commented_entries(text)
    lines = text.lines
    out = []
    i = 0
    while i < lines.size
      line = lines[i]
      if line =~ /\A    (\S[^:]*):\s*\z/
        key = Regexp.last_match(1)
        body = []
        j = i + 1
        body << lines[j] && j += 1 while j < lines.size && (lines[j] =~ /\A {5,}\S/ || lines[j].strip.empty?)
        content = body.reject { _1.strip.empty? }
        if content.any? { _1 =~ /\A\s+# / }
          last = body.rindex { !_1.strip.empty? }
          quoted = body[0..last].map { |l| l.gsub("\\") { "\\\\" }.gsub('"', '\"') }
          first = quoted.shift.strip
          quoted[-1] = quoted[-1].chomp + "\"\n" unless quoted.empty?
          first += "\"" if quoted.empty?
          out << "    #{key}: \"#{first}\n" << quoted.join << body[(last + 1)..].join
          i = j
          next
        end
      end
      out << line
      i += 1
    end
    out.join
  end
end
