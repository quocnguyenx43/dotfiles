# Recipes source bash scripts that use bashisms (process substitution `< <(...)`,
# arrays, BASH_SOURCE). Default make SHELL is /bin/sh (POSIX mode) which disables
# those, so force bash.
SHELL := /bin/bash

all: install

encrypt:
	./keys/encrypt.sh

decrypt:
	./keys/decrypt.sh

install:
	chmod +x ./scripts/state.sh ./scripts/stow.sh && \
		. ./scripts/state.sh && \
		. ./scripts/stow.sh
	@if [ -d ./apps ]; then \
		$(MAKE) -C ./apps install; \
	fi
	$(MAKE) link-agents

# Link ~/.agents (instruction, skills, rules, agents) into each agent's native dir.
# Pass ARGS="--dry-run" or ARGS="--unlink".
link-agents:
	chmod +x ./scripts/agents.sh && ./scripts/agents.sh $(ARGS)

uninstall:
	chmod +x ./scripts/agents.sh && ./scripts/agents.sh --unlink
	@if [ -d ./apps ]; then \
		$(MAKE) -C ./apps uninstall; \
	fi
	chmod +x ./scripts/clean.sh && ./scripts/clean.sh

os-macos:
	chmod +x ./macos/os.sh && ./macos/os.sh

.PHONY: all encrypt decrypt install link-agents uninstall os-macos os-arch
