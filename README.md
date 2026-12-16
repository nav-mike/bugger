# Bugger

A Ruby background worker for RAG-based bug report analysis, fault localization, and quantitative evaluation against historical pull requests.

## Overview

`bugger` takes a bug report (such as a GitHub issue) and, instead of sending the raw issue text to an LLM in isolation, retrieves relevant context from the target repository first:

1. **Input**: Bug report text (e.g., issue title and body describing a failure such as a nil pointer error).
2. **Context Retrieval**: Searches the indexed snapshot of the target repository for relevant code snippets and documentation.
3. **Structured LLM Analysis**: Combines the bug description and retrieved context into a single prompt and requests a **strict JSON report** containing:
   - Most likely affected files
   - Root cause analysis
   - Verification and fix plan
4. **Ground-Truth Evaluation**: Compares the model's structured output against the actual merged PR that resolved the issue to measure accuracy quantitatively.

## Evaluation Methodology

To evaluate the pipeline without leaking future fixes:

1. **Pin a Historical Snapshot (`commit_sha`)**: Select a past commit (e.g., 6–12 months ago) and index only that code snapshot so the system has no knowledge of later changes.
2. **Collect Evaluation Dataset**: Gather 30–50 closed bug issues created after `commit_sha` that have a linked merged PR.
   - **Agent Input**: Issue title and body.
   - **Ground Truth**: List of changed files from the PR diff and a short summary of the fix.
3. **Run Pipeline & Track Metrics**:
   - **File Localization Accuracy**: How often the worker identifies the actual changed files.
   - **Cost & Latency**: Total run cost across the ticket batch (e.g., 30 tickets) and average seconds per ticket.
   - **Failure Attribution**: Whether errors came from **retrieval failure** (the relevant file was never retrieved) or **reasoning failure** (the right file was retrieved, but the LLM drew the wrong conclusion).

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
```

Or require the library in Ruby:

```ruby
require_relative "lib/bugger"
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
- `.github/workflows/ci.yml` — GitHub Actions CI workflow (tests and RuboCop)
- `AGENTS.md` — Guidance for AI coding agents
