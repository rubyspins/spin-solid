# frozen_string_literal: true

require_relative "spin_solid/version"

if RUBY_ENGINE != "spinel"
  require_relative "spin_solid/generator"
  require_relative "spin_solid/road_frontend"
end
