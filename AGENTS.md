# AGENTS.md

Guidance for AI coding agents working in this repository.

## Project Overview

`bugger` is a Ruby 4.0 background worker project for RAG-based bug report analysis, fault localization, and quantitative evaluation against historical pull requests (currently initialized with a minimal library, CLI, Minitest suite, and RuboCop configuration).

### Core Pipeline & Evaluation Design

- **Retrieval-Augmented Analysis**: Never send a raw bug report (GitHub issue title/body) to an LLM alone. First retrieve relevant code snippets and documentation from the indexed repository, assemble them with the issue text into a single prompt, and request a **strict JSON report** (likely affected files, root cause, and verification/fix plan).
- **Leak-Free Historical Benchmarking**: Index a fixed historical snapshot (`commit_sha`, e.g., 6–12 months in the past) so the index contains no knowledge of future fixes.
- **Ground-Truth Evaluation**: Benchmark against 30–50 closed bug issues after `commit_sha` that have linked merged PRs (ground truth: PR diff file list and short fix summary).
- **Required Metrics & Error Attribution**:
  - File localization accuracy (whether the expected files were found).
  - Total batch cost (e.g., across 30 tickets) and latency (seconds per ticket).
  - Failure breakdown distinguishing **retrieval misses** (target file not retrieved) from **LLM reasoning errors** (target file retrieved, wrong conclusion).

## Layout

- `lib/bugger.rb` — Main `Bugger` module
- `lib/bugger/version.rb` — `Bugger::VERSION`
- `bin/bugger` — Executable CLI script
- `test/` — Minitest test files (`*_test.rb`) and `test_helper.rb`
- `Gemfile` / `Gemfile.lock` — Bundler dependency definitions
- `Rakefile` — Defines `test`, `rubocop`, and `default` tasks
- `.github/workflows/ci.yml` — GitHub Actions CI workflow (tests and RuboCop)

## Commands

- Install dependencies: `bundle install`
- Run CLI: `bundle exec bin/bugger`
- Run tests: `bundle exec rake test`
- Run linter: `bundle exec rake rubocop`
- Run all checks (tests + RuboCop): `bundle exec rake`

## Conventions

- Include `# frozen_string_literal: true` at the top of Ruby files.
- Follow the RuboCop rules in `.rubocop.yml` (double-quoted strings, Ruby 4.0 target).
- Keep retrieval and LLM analysis stages cleanly decoupled and inspectable so evaluation runs can attribute failures (retrieval miss vs. reasoning error) and track token cost and per-ticket latency.
- Ensure repository indexing respects the pinned `commit_sha` snapshot boundary with no future-commit leakage.
- Enforce strict JSON schema validation on LLM outputs.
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
  - Always update branch (`main`, `develop`) before start feature.
  - When you have a big feature, split it to small atomic commits.
  - When you think we're ready, create a release PR to `main`. Think about before any new task.
- Sign every commit with a `Co-Authored-By` trailer at the end of the commit message (separated by a blank line):
  `Co-Authored-By: Antigravity <noreply@google.com>`
  
