# frozen_string_literal: true

require "test_helper"
require "open3"

class BuggerTest < Minitest::Test
  def test_has_version
    refute_nil Bugger::VERSION
  end

  def test_hello_default
    assert_equal "Hello, World!", Bugger.hello
  end

  def test_hello_custom_name
    assert_equal "Hello, Ruby!", Bugger.hello("Ruby")
  end

  def test_hello_blank_name_falls_back_to_world
    assert_equal "Hello, World!", Bugger.hello("   ")
    assert_equal "Hello, World!", Bugger.hello(nil)
  end

  def test_cli_outputs_hello_world
    bin_path = File.expand_path("../bin/bugger", __dir__)
    stdout, status = Open3.capture2(RbConfig.ruby, bin_path)

    assert_predicate status, :success?
    assert_equal "Hello, World!\n", stdout
  end
end
