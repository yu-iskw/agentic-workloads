.PHONY: lint
lint:
	trunk check --all

.PHONY: format
format:
	trunk fmt --all

.PHONY: sync
sync:
	./sync_skills.sh
	./sync_agents.sh
