SHELL := /bin/sh

.PHONY: test check install uninstall

test:
	@tests/run.sh

check:
	@if command -v shellcheck >/dev/null 2>&1; then shellcheck keyman install.sh uninstall.sh keyman.d/*.sh tests/*.sh; fi

install:
	@./install.sh

uninstall:
	@./uninstall.sh
