.PHONY: help infra-up infra-down test

help:
	@echo "Available targets: infra-up infra-down test"

infra-up:
	docker compose up -d postgres

infra-down:
	docker compose down

test:
	@set -eu; \
	ran=0; \
	if [ -f backend/pyproject.toml ] || [ -f backend/requirements.txt ]; then \
		echo "Running backend tests..."; \
		(cd backend && python -m pytest); \
		ran=1; \
	else \
		echo "Backend tests: not configured yet (placeholder structure only)."; \
	fi; \
	if [ -f frontend/package.json ]; then \
		echo "Running frontend tests..."; \
		(cd frontend && npm test -- --run); \
		ran=1; \
	else \
		echo "Frontend tests: not configured yet (placeholder structure only)."; \
	fi; \
	if [ "$$ran" -eq 0 ]; then \
		echo "No test suite is configured; make test cannot report success." >&2; \
		exit 1; \
	fi
