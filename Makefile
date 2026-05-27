.PHONY: install update link lint test

install:
	./install.sh

update:
	./scripts/update.sh

link:
	./scripts/link.sh

lint:
	shellcheck scripts/*.sh
	shellcheck shell/*.zsh
	shellcheck --exclude=SC1090,SC1091 shell/zshrc shell/plugins.zsh

test: lint
	@echo "All checks passed"
