PRIVATE := $(or $(DOTFILES_PRIVATE),$(abspath ../dotfiles-private))
KEYS := $(PRIVATE)/keys
AGENTKIT ?= $(abspath ../qn-agentkit)

# mise gets its own config folder, so the profile never leaks into other mise projects.
CONFIG := $(HOME)/.config/dotfiles
PROFILE ?= $(shell cat $(CONFIG)/profile 2>/dev/null)

ENVS := $(PROFILE)
ifneq ($(wildcard $(KEYS)/.env.keys),)
ENVS := $(PROFILE),keys
WITH_KEYS := dotenvx run -q --overload -f $(KEYS)/.env.encrypted -fk $(KEYS)/.env.keys --
endif
MISE := umask 077 && cd $(CONFIG) && MISE_CONFIG_DIR=$(CONFIG) MISE_ENV=$(ENVS) $(WITH_KEYS) mise dot

# First run on a machine: make install PROFILE=work (or personal). The choice is saved.
install: link packages
	@$(MISE) apply
	@$(MAKE) agents
	@$(MAKE) stablebar

# Which files differ from the repos, and which packages are in no Brewfile. Do not use `mise dot diff`: it prints key values.
status: link
	@$(MISE) status
	@./scripts/brew-unlisted.sh

uninstall: link
	@$(MISE) unapply

link:
	@case "$(PROFILE)" in work|personal) ;; *) echo "Run: make install PROFILE=work (or personal)"; exit 1;; esac
	@[ ! -d $(KEYS) ] || [ -f $(KEYS)/.env.keys ] || { echo "Copy .env.keys from your backup to $(KEYS), then run this again"; exit 1; }
	@rm -rf $(CONFIG)/conf.d && mkdir -p $(CONFIG)/conf.d
	@ln -s $(CURDIR) $(wildcard $(PRIVATE)/work) $(CONFIG)/conf.d/
	@echo $(PROFILE) > $(CONFIG)/profile

# Homebrew packages that are missing. Never upgrades. A failed package does not stop the install.
packages:
	@for f in Brewfile $(if $(filter work,$(PROFILE)),$(wildcard $(PRIVATE)/work/Brewfile)); do \
		brew bundle check --no-upgrade --file=$$f >/dev/null 2>&1 || brew bundle install --no-upgrade --file=$$f || echo "Some packages in $$f failed"; \
	done

# Agent instructions and skills, then the agent tools. ARGS=--dry-run previews.
agents:
	@if [ -d $(AGENTKIT) ]; then $(MAKE) -C $(AGENTKIT) install ARGS="$(ARGS)"; else echo "skip: no $(AGENTKIT)"; fi
	@./scripts/agents.sh install $(ARGS)

# StableBar's Store packages, agent hooks and login item.
stablebar:
	@./scripts/stablebar.py

# Encrypt the values that you typed in .env.encrypted.
encrypt:
	@cd $(KEYS) && dotenvx encrypt -f .env.encrypted -fk .env.keys

# Write a readable copy to .env. Stops if Git does not ignore that file.
decrypt:
	@cd $(KEYS) && { git check-ignore -q .env || { echo "Stop: Git does not ignore .env"; exit 1; }; } && umask 077 && rm -f .env && dotenvx decrypt -f .env.encrypted -fk .env.keys --stdout > .env

# Modifier Keys of the external keyboard. MODE=win if the keyboard is in Win mode, MODE=status to only look.
keyboard:
	@./macos/keyboard/keyboard.sh $(or $(MODE),mac)

os-macos:
	@./macos/os.sh

# Copy the dsh and dsh-tui choices into the repo. dsh rewrites these files through a rename, so a link would break.
dsh-pull:
	@cp -p $(HOME)/.dsh-tui/settings.json $(HOME)/.dsh-tui/model.json common/dsh-tui/
	@for p in dsh-tui headless web; do for n in cordis.patch.yml package.json; do f=$(HOME)/.dsh/profiles/$$p/$$n; cmp -s $$f common/dsh/profiles/$$p/$$n || cp -p $$f common/dsh/profiles/$$p/$$n; done; done
	@echo "Copied the dsh and dsh-tui choices into common/"

.PHONY: install status uninstall link packages agents stablebar encrypt decrypt keyboard os-macos dsh-pull
