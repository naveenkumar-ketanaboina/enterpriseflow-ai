.PHONY: help infra-up infra-down test

help:
	@echo "Available targets: infra-up infra-down test"

infra-up:
	docker compose up -d postgres

infra-down:
	docker compose down

test:
	@if [ -d backend/tests ]; then echo "Run backend tests from backend/"; fi
	@if [ -d frontend/tests ]; then echo "Run frontend tests from frontend/"; fi

