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
	$(MAKE) agents

# Agents: instructions, rules and skills from qn-agentkit, then every agent tool
# installer in scripts/agents (scripts that take install|uninstall).
# Pass ARGS="--dry-run" to preview.
# qn-agentkit sits next to this repo (~/qn/personal or ~/qn/area/repos).
AGENTKIT ?= $(abspath $(CURDIR)/../qn-agentkit)
agents:
	@if [ -d "$(AGENTKIT)" ]; then \
		$(MAKE) -C "$(AGENTKIT)" install ARGS="$(ARGS)"; \
	else \
		echo "skip: qn-agentkit not found at $(AGENTKIT)"; \
	fi
	@for f in $$(grep -l 'install)' ./scripts/agents/*.sh); do \
		echo "tool: $$f"; \
		bash "$$f" install $(ARGS); \
	done

uninstall:
	@if [ -d ./apps ]; then \
		$(MAKE) -C ./apps uninstall; \
	fi
	chmod +x ./scripts/clean.sh && ./scripts/clean.sh

os-macos:
	chmod +x ./macos/os.sh && ./macos/os.sh

.PHONY: all encrypt decrypt install agents uninstall os-macos os-arch
