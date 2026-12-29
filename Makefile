.PHONY: check test build release

# Replace each recipe. They fail until then, so that no hook or CI run passes
# without checking anything.
TODO = @echo "make $@: not set up yet, edit the Makefile" >&2; exit 1

# Formatter in check mode, linter, type checker.
check:
	$(TODO)

test:
	$(TODO)

build:
	$(TODO)

# Release archives for all platforms -> dist/. CI passes VERSION without the "v".
release:
	$(TODO)
