# frozen_string_literal: true

require "spin_solid"

raise "bad version" unless SpinSolid::VERSION.is_a?(String) && !SpinSolid::VERSION.empty?
raise "bad stack" unless SpinSolid::STACK["solid-js"] == "2.0.4"
raise "bad civet" unless SpinSolid::STACK["@danielx/civet"] == "0.11.17"

puts "spin_solid #{SpinSolid::VERSION} (#{RUBY_ENGINE}): ok"
