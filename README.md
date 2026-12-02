# enterpriseflow-ai
Enterprise-grade AI-powered workflow management platform featuring scalable REST APIs, workflow automation, event-driven processing, intelligent search, and modern DevOps practices.

## Repository structure

- `backend/` API, domain logic, workers, migrations, and backend tests
- `frontend/` web application and frontend tests
- `tests/e2e/` future cross-application end-to-end tests
- `infra/` Docker, Kubernetes, and Terraform assets
- `docs/` architecture, API, and operations documentation
- `scripts/` repeatable development and release utilities
- `.github/workflows/` CI/CD automation

## Local development

1. Copy `.env.example` to `.env` and update local values.
2. Start the local database with `make infra-up`.
3. Follow the setup instructions in `backend/README.md` and
   `frontend/README.md` as each application is implemented.

Stop local infrastructure with `make infra-down`.
