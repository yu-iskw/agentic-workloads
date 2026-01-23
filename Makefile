.PHONY: lint
lint:
	trunk check --all

.PHONY: format
format:
	trunk fmt --all
