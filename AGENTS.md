# AGENTS.md

Instructions for AI agents and human maintainers working on `runbook`.

## What this repository is

`runbook` is a single-file POSIX shell CLI that reads command notes from the
user's system and renders them in the terminal. It is the **tool**, not the
notes. User runbooks live in:

```text
${XDG_DATA_HOME:-$HOME/.local/share}/runbook/runbooks/
```

Never commit user runbooks, project paths, credentials, or local data to this
repository.

## Non-negotiables

- POSIX `sh` only. Do not introduce Bash-only syntax (`[[`, arrays, `local`,
  process substitution, `mapfile`, `read -p`, etc.).
- The installable program is exactly one file: `runbook`.
- Runtime dependencies are limited to POSIX utilities already present on a
  minimal Unix system: `awk`, `sed`, `find`, `sort`, `git` (optional, for project
  detection), and basic shell builtins.
- No Python, Node, Ruby, database, daemon, HTTP client, plugin system, or
  configuration framework.
- No project-specific behavior. The CLI must work in any directory and must
  never read `docs/runbooks`, `.runbook`, or repository files.
- Keep the tool small and auditable. Prefer deleting code over adding a flag.

## Behavior contract

| Invocation | Expected output |
|---|---|
| `runbook` | Numbered list of runbooks for the current project |
| `runbook -l` | Same as `runbook` |
| `runbook <n>` | Summary: title, step headings, first shell block per step |
| `runbook <name>` | Same, resolved by file name |
| `runbook <n> <step>` | Summary of one step |
| `runbook explain <n>` | Full Markdown detail |
| `runbook -e <name>` | Edit or create a runbook in the system store |

Rules:

- Summary output must **not** include description, expected output, actual
  output, verification, or rollback. Those belong to `explain`.
- Numbers are positions in the current listing, not permanent IDs.
- Listing order is deterministic: sort by file name.
- A runbook matches the current project when its `Project:` line equals the Git
  root (or current directory). `Project: *` or no line means global. The legacy
  `Projeto:` spelling must keep working.
- The CLI must not create the user data directory until it needs it.

## Rendering contract

- Markdown rendering happens in `awk`.
- Supported: headings, lists, blockquotes, horizontal rules, `**bold**`,
  inline code, fenced code blocks.
- Shell code blocks are green; non-shell blocks are dim.
- Keep output copy-pasteable. Do not add a prompt (`$`) to command lines.
- ANSI colors are optional; do not make them required for parsing.

## Testing

Run before every commit:

```sh
make lint
make test
```

Equivalent:

```sh
sh -n runbook
sh -n tests/smoke.sh
sh tests/smoke.sh
```

The smoke test creates a temporary `RUNBOOK_HOME`, so it must never touch the
real user data directory.

When changing behavior, add or update a smoke assertion. If a change cannot be
tested automatically, explain why in the pull request.

## Documentation

- `README.md` is the user-facing source of truth.
- `CHANGELOG.md` gets an entry for every user-visible change.
- `CONTRIBUTING.md` describes the contribution process.
- `AGENTS.md` (this file) describes implementation constraints.
- Keep documentation in English. User runbooks may be in any language.

## Commit and pull request style

Use Conventional Commits:

```text
feat: add step filtering
fix: keep numbers stable while listing
docs: document the Project header
test: cover the empty project case
```

Pull requests should include:

1. The problem being solved.
2. The behavior before and after.
3. Test evidence (`make test` output or a short transcript).
4. Documentation updates.
5. Any compatibility note, especially around `Project:`/`Projeto:`.

## Release checklist

1. Update `CHANGELOG.md`.
2. Run `make lint test`.
3. Commit with a Conventional Commit message.
4. Tag with `vX.Y.Z`.
5. Push the branch and the tag.

## Security

Do not add network access, remote code execution, or automatic execution of
runbook commands. `runbook` displays commands; it does not run them by design.
