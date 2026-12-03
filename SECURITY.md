# Security policy

## Supported versions

Only the latest release on the default branch receives security fixes.

## Reporting a vulnerability

Do not open a public issue for a security problem.

Use GitHub's private vulnerability reporting:

1. Open the repository page.
2. Go to **Security**.
3. Select **Report a vulnerability**.
4. Describe the issue, the affected version or commit, and a minimal
   reproduction.

If private reporting is unavailable, contact the maintainer listed in the
repository profile. Include enough detail to reproduce the issue without
sharing secrets.

## Scope

`runbook` is a local, read-only renderer for Markdown files. It does not execute
commands from runbooks, does not open network connections, and does not write
outside the configured `RUNBOOK_HOME`.

Security-relevant areas include:

- Path handling and template creation in `runbook -e`
- Project detection via `git`
- Terminal escape injection from untrusted Markdown
- Shell injection through crafted runbook names or project paths

## What to include

- The exact command used.
- The runbook content, with private paths removed.
- Your shell and `awk` implementation.
- The observed and expected behavior.

Please allow a reasonable amount of time for a fix before public disclosure.
