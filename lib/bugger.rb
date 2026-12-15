# frozen_string_literal: true

require_relative "bugger/version"

# Top-level namespace for the Bugger project.
module Bugger
  # Returns a greeting for the given name.
  #
  # @param name [String] recipient name
  # @return [String]
  def self.hello(name = "World")
    target = name.to_s.strip
    target = "World" if target.empty?
    "Hello, #{target}!"
  end
end
