.PHONY: all lint test check install

all: check

lint:
	sh -n runbook
	sh -n tests/smoke.sh

test:
	sh tests/smoke.sh

check: lint test

install:
	install -m 755 runbook $(HOME)/.local/bin/runbook
