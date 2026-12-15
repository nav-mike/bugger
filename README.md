# Bugger

A minimal Ruby "Hello, World!" project.

## Requirements

- Ruby 4.0.10 (see `.ruby-version`)
- Bundler

## Setup

```bash
bundle install
```

## Usage

Run the CLI:

```bash
bundle exec bin/bugger
# => Hello, World!

bundle exec bin/bugger Ruby
# => Hello, Ruby!
```

Or use the library directly in Ruby:

```ruby
require_relative "lib/bugger"

puts Bugger.hello
# => Hello, World!
```

## Development

Run the test suite:

```bash
bundle exec rake test
```

Run RuboCop:

```bash
bundle exec rake rubocop
```

Run both tests and linter (default Rake task):

```bash
bundle exec rake
```

## Project Structure

- `bin/bugger` — CLI entry point
- `lib/bugger.rb` — Core library module
- `lib/bugger/version.rb` — Project version constant
- `test/bugger_test.rb` — Minitest test suite
- `Gemfile` — Ruby dependencies
- `Rakefile` — Test and lint tasks
- `.rubocop.yml` — RuboCop configuration
- `AGENTS.md` — Guidance for AI coding agents
