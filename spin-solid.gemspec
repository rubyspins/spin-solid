# frozen_string_literal: true

require_relative "lib/spin_solid/version"

Gem::Specification.new do |spec|
  spec.name = "spin-solid"
  spec.version = SpinSolid::VERSION
  spec.authors = ["Ruby Spins"]
  spec.summary = "Solid 2 + Civet frontend starter gem, standalone or with spin-road"
  spec.description = "Generates a Solid 2 + Civet frontend starter that also supports plain JS, JSX, TS and TSX side by side. Use standalone with `spin-solid new` or plug into Road with `road new NAME --frontend solid`."
  spec.license = "MIT"
  spec.homepage = "https://github.com/rubyspins/spin-solid"
  spec.metadata = {
    "source_code_uri" => spec.homepage,
    "changelog_uri" => "#{spec.homepage}/blob/main/CHANGELOG.md",
    "rubygems_mfa_required" => "true"
  }
  spec.required_ruby_version = ">= 3.2"
  spec.add_dependency "spin-frontend", "~> 0.1.0"

  frontend_files = File.readlines(File.join(__dir__, "templates/frontend/FILES"), chomp: true)
                       .reject { |l| l.empty? || l.start_with?("#") }
                       .map { |f| File.join("templates/frontend", f) }
  road_files = File.readlines(File.join(__dir__, "templates/road/FILES"), chomp: true)
                   .reject { |l| l.empty? || l.start_with?("#") }
                   .map { |f| File.join("templates/road", f) }

  spec.files = [
    "README.md",
    "CHANGELOG.md",
    "LICENSE",
    "spin.toml",
    "spin-solid.rb",
    "spin_solid.rb",
    "exe/spin-solid",
    "templates/frontend/FILES",
    "templates/road/FILES",
    *Dir.glob("lib/**/*.rb", base: __dir__).sort,
    *frontend_files,
    *road_files
  ].uniq
  spec.bindir = "exe"
  spec.executables = ["spin-solid"]
  spec.require_paths = ["lib"]
end
