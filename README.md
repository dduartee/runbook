# runbook

[![CI](https://github.com/dduartee/runbook/actions/workflows/ci.yml/badge.svg)](https://github.com/dduartee/runbook/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

A suckless command-line tool for keeping the commands you actually run.

Agents are good at finding the right command inside a repository. Humans are
not. `runbook` gives the agent a place to write the command sequence down and
gives the human a fast, terminal-native way to read it back.

Runbooks are plain Markdown files stored in **your system**, outside the
project repository. The CLI is a single POSIX `sh` script with no runtime
dependencies beyond `awk`, `sed`, `find`, and `sort`.

## Why

A command history answers "what ran". A runbook answers "what should I run next,
in which order, and how do I know it worked".

`runbook` is designed for the moment when you enter a project directory and need
to know how to build, test, migrate, deploy, or diagnose it, without asking an
agent to rediscover the commands.

## Features

- Project-aware: runbooks are filtered by the current Git root or directory.
- Stored outside the repository, so command notes do not pollute commits.
- Numbered listing for quick selection.
- Fast summary: title and main command of each step.
- Full detail on demand: expected output, verification, rollback.
- Markdown rendered in the terminal with colors and code blocks.
- No Python, Node, database, daemon, or configuration framework.
- POSIX `sh` only; easy to audit and vendor.

## Install

```sh
git clone https://github.com/dduartee/runbook.git
install -m 755 runbook/runbook ~/.local/bin/runbook
```

Make sure `~/.local/bin` is in your `PATH`.

Alternatively, symlink the script so updates from `git pull` are immediate:

```sh
ln -s "$PWD/runbook/runbook" ~/.local/bin/runbook
```

## Quick start

Inside any project directory:

```sh
runbook
```

```text
Runbooks para /home/you/projects/api

   1  abrir-dashboard-dev.md           Open the development dashboard
   2  aplicar-migrations.md            Apply pending migrations
   3  diagnosticar-api-fora.md         Diagnose an API or database outage
   4  subir-mysql-e-api-dev.md         Start MySQL and the API in development
```

Read the summary of a runbook:

```sh
runbook 4
```

Read the full detail, including expected output, verification, and rollback:

```sh
runbook explain 4
```

Create or edit a runbook:

```sh
runbook -e subir-mysql-e-api-dev
```

The new file is created in the system data directory with the current project
already filled in.

## Usage

| Command | What it does |
|---|---|
| `runbook` | List runbooks for the current project |
| `runbook -l` | Same as `runbook` |
| `runbook <n>` | Show title and main commands of runbook number `<n>` |
| `runbook <name>` | Same, by file name |
| `runbook <n> <step>` | Show commands of one step |
| `runbook <name> <step>` | Same, by file name |
| `runbook explain <n>` | Show the full detail of runbook number `<n>` |
| `runbook -e <name>` | Edit or create a runbook |
| `runbook -h` | Show help |

Numbers are positions in the current listing. They are not permanent IDs; the
file name is the stable identity.

## Storage

Everything lives in the system, never in the repository:

```text
${XDG_DATA_HOME:-$HOME/.local/share}/runbook/
  runbooks/*.md
  README.md
```

Override the location with `RUNBOOK_HOME`:

```sh
RUNBOOK_HOME="$HOME/.runbook" runbook
```

## Runbook format

A runbook is Markdown. The first `#` heading is the title. A `Project:` line
selects the project; `Project: *` or no line makes it global. The legacy
`Projeto:` spelling is still accepted.

````markdown
# Start MySQL and the API in development

Short description shown only in `runbook explain`.

Project: /home/you/projects/api

## Step 1 — start MySQL

What it does: starts the container and waits for health.

```bash
docker compose up -d
```

**Expected**
```
STATUS ... (healthy)
```

**Actual**

Verify:
```bash
docker compose ps
```

If the port is busy: stop the other MySQL before continuing.

## Rollback

```bash
docker compose down
```
````

`runbook` shows only the title, step headings, and the first shell block of each
step. `runbook explain <n>` renders the whole file, including description,
expected output, actual result, verification, and rollback.

Supported Markdown in the renderer:

- `#`, `##`, `###`
- lists with `-` or `*`
- blockquotes with `>`
- horizontal rules with `---`
- `**bold**` and `` `inline code` ``
- fenced code blocks

## Architecture

```text
project root -> filter system runbooks -> resolve name/number -> render Markdown
```

The project root is the top level of the current Git repository, or the current
directory when there is no Git repository.

The CLI never reads `docs/runbooks`, `.runbook`, or any other project file.
Project association is explicit in each runbook's `Project:` metadata.

## Development

Requirements: a POSIX shell and `awk`.

```sh
make lint
make test
```

or directly:

```sh
sh -n runbook
sh tests/smoke.sh
```

The smoke test creates a temporary `RUNBOOK_HOME`, writes a runbook, and checks
listing, summary, and detail output.

## Contributing

Contributions are welcome. Read [CONTRIBUTING.md](CONTRIBUTING.md) and
[AGENTS.md](AGENTS.md) before changing behavior.

- Use [GitHub Issues](https://github.com/dduartee/runbook/issues) for bugs and
  proposals.
- Use [GitHub Discussions](https://github.com/dduartee/runbook/discussions) for
  open-ended questions if enabled.
- Report security issues privately as described in [SECURITY.md](SECURITY.md).

## License

MIT. See [LICENSE](LICENSE).
