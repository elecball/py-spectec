SWITCH ?= py-spectec
PYTHON ?= $(if $(wildcard .venv/bin/python),$(CURDIR)/.venv/bin/python,python3)
DUNE = opam exec --switch=$(SWITCH) -- dune

.PHONY: build test
build:
	$(DUNE) build --promote-install-files=false --only-packages=spectec,py-spectec @install

test: build
	$(DUNE) exec --no-build -- env "$(PYTHON)" scripts/diff_test.py
