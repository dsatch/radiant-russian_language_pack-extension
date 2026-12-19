require "rake/testtask"

# The language pack inside Radiant.
Rake::TestTask.new(:test) do |t|
  t.libs << "test" << "lib"
  t.pattern = "test/**/*_test.rb"
  t.warning = false
end

task default: :test
