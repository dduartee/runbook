# Changelog

All notable changes to this project are documented here.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/).

## [Unreleased]

## [0.1.0] - 2026-12-03

### Added

- Single-file POSIX `sh` CLI with no runtime dependencies beyond `awk`, `sed`,
  `find`, and `sort`.
- Numbered listing of runbooks for the current Git project or directory.
- Summary view with title and main command per step.
- Full detail view with description, expected output, verification, and
  rollback.
- Markdown rendering in the terminal with headings, lists, blockquotes, inline
  formatting, and fenced code blocks.
- System-wide storage under `${XDG_DATA_HOME:-$HOME/.local/share}/runbook`.
- `Project:` metadata with legacy `Projeto:` compatibility.
- `runbook -e` template creation.
- Smoke tests and CI.

[Unreleased]: https://github.com/dduartee/runbook/compare/v0.1.0...HEAD
[0.1.0]: https://github.com/dduartee/runbook/releases/tag/v0.1.0
