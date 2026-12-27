# Recipes source bash scripts that use bashisms (process substitution `< <(...)`,
# arrays, BASH_SOURCE). Default make SHELL is /bin/sh (POSIX mode) which disables
# those, so force bash.
SHELL := /bin/bash
, := ,

all: install

encrypt:
	./keys/encrypt.sh

decrypt:
	./keys/decrypt.sh

# mise reads its own config folder, so the profile never leaks into other mise projects.
PRIVATE := $(or $(DOTFILES_PRIVATE),$(abspath $(CURDIR)/../dotfiles-private))
CONFIG := $(HOME)/.config/dotfiles
PROFILE ?= $(shell cat $(CONFIG)/profile 2>/dev/null)
HAS_KEYS := $(wildcard $(PRIVATE)/keys/.env.keys)
KEYS := $(if $(HAS_KEYS),dotenvx run -q --overload -f $(PRIVATE)/keys/.env.encrypted -fk $(PRIVATE)/keys/.env.keys --)
MISE := umask 077 && cd $(CONFIG) && MISE_CONFIG_DIR=$(CONFIG) MISE_ENV=$(if $(HAS_KEYS),keys$(,))$(PROFILE) $(KEYS) mise dot

# First run on a machine: make install PROFILE=work (or personal). The choice is saved.
install: link
	@$(MISE) apply
	$(MAKE) agents

# Which files differ from the repos. Do not use `mise dot diff`: it prints key values.
status: link
	@$(MISE) status

link:
	@case "$(PROFILE)" in work|personal) ;; *) echo "Run: make install PROFILE=work (or personal)"; exit 1;; esac
	@mkdir -p $(CONFIG)/conf.d
	@echo $(PROFILE) > $(CONFIG)/profile
	@ln -sfn $(CURDIR) $(CONFIG)/conf.d/dotfiles
	@if [ -d $(PRIVATE)/work ]; then ln -sfn $(PRIVATE)/work $(CONFIG)/conf.d/work; else rm -f $(CONFIG)/conf.d/work; fi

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

uninstall: link
	@$(MISE) unapply

os-macos:
	chmod +x ./macos/os.sh && ./macos/os.sh

.PHONY: all encrypt decrypt install status link agents uninstall os-macos os-arch
