#!/bin/sh
set -eu

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

export RUNBOOK_HOME="$TMP/home"
mkdir -p "$RUNBOOK_HOME/runbooks"

cat > "$RUNBOOK_HOME/runbooks/demo.md" <<'EOF'
# Demo runbook

Description that must appear only in explain.

Project: *

## Step 1 — first

What it does: prints one.

```bash
echo one
```

**Expected**
```
one
```

**Actual**

Verify:
```bash
echo verify
```
EOF

fail() {
    printf 'FAIL: %s\n' "$1" >&2
    exit 1
}

out=$("$ROOT/runbook" -l)
printf '%s\n' "$out" | grep -q 'Demo runbook' || fail "list did not show the title"
printf '%s\n' "$out" | grep -q 'demo.md' || fail "list did not show the file name"

out=$("$ROOT/runbook" 1)
printf '%s\n' "$out" | grep -q 'echo one' || fail "summary did not show the main command"
if printf '%s\n' "$out" | grep -q 'Description that must appear only in explain'; then
    fail "summary leaked the description"
fi
if printf '%s\n' "$out" | grep -q 'echo verify'; then
    fail "summary leaked the verification command"
fi

out=$("$ROOT/runbook" explain 1)
printf '%s\n' "$out" | grep -q 'Description that must appear only in explain' || fail "explain did not show the description"
printf '%s\n' "$out" | grep -q 'echo verify' || fail "explain did not show the verification command"

out=$("$ROOT/runbook" 1 1)
printf '%s\n' "$out" | grep -q 'echo one' || fail "step mode did not show the command"

printf 'smoke: ok\n'
