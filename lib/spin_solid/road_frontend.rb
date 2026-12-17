# frozen_string_literal: true

require_relative "version"
require_relative "generator"

module SpinSolid
  # Optional plugin adapter loaded by `road new NAME --frontend solid`.
  # Has no runtime dependency on spin-road.
  module RoadFrontend
    module_function

    def entries
      Generator.road_entries
    end

    def next_steps(dest)
      shown = dest.include?(" ") ? %("#{dest}") : dest
      if File.file?(File.join(dest, "road.frontend.json"))
        return ["next: cd #{shown} && road spin-up"]
      end

      # Older Road starters run the two servers separately.
      fe_dest = File.join(dest, "frontend")
      fe_shown = fe_dest.include?(" ") ? %("#{fe_dest}") : fe_dest
      [
        "next: cd #{shown} && bundle install && bundle exec ruby server.rb migrate && bundle exec road server --port 4593",
        "frontend: cd #{fe_shown} && pnpm install --frozen-lockfile && pnpm dev"
      ]
    end
  end
end
