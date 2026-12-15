# AGENTS.md

Guidance for AI coding agents working in this repository.

## Project Overview

`bugger` is a Ruby 4.0 project initialized with a minimal "Hello, World!" library, CLI, Minitest suite, and RuboCop configuration.

## Layout

- `lib/bugger.rb` — Main `Bugger` module
- `lib/bugger/version.rb` — `Bugger::VERSION`
- `bin/bugger` — Executable CLI script
- `test/` — Minitest test files (`*_test.rb`) and `test_helper.rb`
- `Gemfile` / `Gemfile.lock` — Bundler dependency definitions
- `Rakefile` — Defines `test`, `rubocop`, and `default` tasks

## Commands

- Install dependencies: `bundle install`
- Run CLI: `bundle exec bin/bugger`
- Run tests: `bundle exec rake test`
- Run linter: `bundle exec rake rubocop`
- Run all checks (tests + RuboCop): `bundle exec rake`

## Conventions

- Include `# frozen_string_literal: true` at the top of Ruby files.
- Follow the RuboCop rules in `.rubocop.yml` (double-quoted strings, Ruby 4.0 target).
- Write unit tests with Minitest under `test/` for any new or changed behavior.
- Keep `README.md` and `AGENTS.md` updated if commands, dependencies, or directory layout change.
