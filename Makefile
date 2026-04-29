.PHONY: install os uninstall

SHELL := /usr/bin/env bash

all: install

install:
	chmod +x ./scripts/init.sh ./scripts/state.sh ./scripts/stow.sh && \
		. ./scripts/init.sh && \
		. ./scripts/state.sh && \
		. ./scripts/stow.sh
	@if [ -d ./apps ]; then \
		$(MAKE) -C ./apps install; \
	fi

os-macos:
	chmod +x ./macos/os.sh && ./macos/os.sh

uninstall:
	@if [ -d ./apps ]; then \
		$(MAKE) -C ./apps uninstall; \
	fi
	chmod +x ./scripts/clean.sh && ./scripts/clean.sh
