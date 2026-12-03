# Contributing to runbook

Thanks for taking the time to improve `runbook`.

This project favors small, auditable changes. A pull request that removes code
is often better than one that adds a flag.

## Before you start

- Read [README.md](README.md) for user-facing behavior.
- Read [AGENTS.md](AGENTS.md) for implementation constraints.
- Search existing [issues](https://github.com/dduartee/runbook/issues) and pull
  requests before opening a new one.
- For a behavior change, open an issue first and describe the problem, not only
  the proposed solution.

## Development setup

Requirements:

- A POSIX shell (`sh`)
- `awk`
- `sed`
- `find`
- `sort`
- `git` (optional, used to detect the project root)

Clone the repository and run the checks:

```sh
git clone https://github.com/dduartee/runbook.git
cd runbook
make lint
make test
```

To try the working copy without installing:

```sh
./runbook
```

To install locally:

```sh
install -m 755 runbook ~/.local/bin/runbook
```

Or symlink it:

```sh
ln -s "$PWD/runbook" ~/.local/bin/runbook
```

## What to change

Good contributions include:

- Bug fixes with a regression test.
- Portability fixes for POSIX shells, BusyBox, macOS, and BSD.
- Rendering improvements that keep output copy-pasteable.
- Documentation fixes and clearer examples.
- New smoke tests for existing behavior.

Please avoid:

- New runtime dependencies.
- Bashisms or GNU-only flags unless guarded by a feature check.
- Automatic execution of runbook commands.
- Storing runbooks in the repository.
- Large configuration layers, plugin systems, or subcommand frameworks.

## Style

- Use 4 spaces for indentation in shell code.
- Quote variable expansions unless word splitting is intentional.
- Keep functions small and named after the operation.
- Prefer `printf` over `echo`.
- Keep user-facing output in English.
- Keep comments in English.
- Do not reformat unrelated lines.

`runbook` is intentionally one file. Do not split it into modules unless the
maintainers agree that the benefit is larger than the auditing cost.

## Testing

Run:

```sh
make lint
make test
```

`make lint` checks shell syntax. `make test` runs `tests/smoke.sh`.

The smoke test must be hermetic:

- It creates its own `RUNBOOK_HOME` in a temporary directory.
- It removes that directory on exit.
- It must not read or write the user's real runbooks.

If you change rendering, add a concise assertion for the changed line. If you
change project matching, cover both `Project:` and the legacy `Projeto:`.

## Commit messages

Use [Conventional Commits](https://www.conventionalcommits.org/):

```text
feat: add numbered selection
fix: keep list output stable when files have spaces
docs: explain the storage location
test: cover an empty project
chore: update CI
```

Keep the subject imperative and under 72 characters. Use the body to explain
why, not what.

## Pull request checklist

- [ ] The change has a clear problem statement.
- [ ] `make lint test` passes.
- [ ] User-visible behavior is documented in `README.md`.
- [ ] `CHANGELOG.md` has an entry.
- [ ] No user data, project paths, or secrets are committed.
- [ ] The change is POSIX-compatible.
- [ ] The summary/detail boundary is preserved: summary stays short, `explain`
      keeps the full detail.

## Review process

Maintainers review for:

1. Correctness and edge cases.
2. Portability.
3. Simplicity and auditability.
4. Documentation and test coverage.

Expect review comments to focus on behavior and constraints rather than style
preferences.

## Reporting bugs

Open an issue with:

- The command you ran.
- The expected output.
- The actual output.
- Your shell, OS, and `awk` implementation (`awk --version` or equivalent).
- A minimal runbook that reproduces the problem, with private paths removed.

Do not paste secrets or real customer data.

## Security

Do not report security issues in a public issue. Follow [SECURITY.md](SECURITY.md).

## Code of conduct

By participating, you agree to follow [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md).
