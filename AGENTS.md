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

## Git Branches and Commits

- Follow **Gitflow** for all branches and commits:
  - Long-lived branches: `main` (production-ready releases) and `develop` (integration branch for upcoming releases).
  - `feature/<name>`: branch from `develop` and merge back into `develop`.
  - `release/<version>`: branch from `develop` for release prep; merge into `main` (tag the release) and back into `develop`.
  - `hotfix/<name>`: branch from `main` for urgent fixes; merge into `main` (tag the release) and back into `develop`.
  - Avoid committing directly to `main` outside of release or hotfix merges; keep commits small, focused, and clearly described.
  - Before merge branch or create a PR run linter and tests.
  - You should have a test coverage more than 90%.
  - Always ask a human about review before make a commit.
  - Do not merge a branch to `main` or `develop`. Create a PR to merge to `develop`. Create a PR with release tag to merge to `main`.
