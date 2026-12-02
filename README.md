# enterpriseflow-ai
Enterprise-grade AI-powered workflow management platform featuring scalable REST APIs, workflow automation, event-driven processing, intelligent search, and modern DevOps practices.

## Approved technology stack

- **Backend:** Python 3.13, FastAPI, Pydantic, SQLAlchemy, and Alembic
- **Database:** PostgreSQL 16
- **Async processing:** Redis-backed workers, introduced when background workflow
  execution is implemented
- **Frontend:** React with TypeScript and Vite
- **Testing:** pytest for backend tests, Vitest/Testing Library for frontend
  tests, and Playwright for cross-application E2E tests
- **Infrastructure:** Docker Compose for local development, Kubernetes for
  deployment, and Terraform for cloud resources
- **CI/CD:** GitHub Actions

The stack is intentionally modular: application dependencies should be added to
their respective `backend/` or `frontend/` manifests as implementation begins.

## Development prerequisites

Install the following before working on the project:

- Git
- Python 3.13 and a virtual environment tool
- Node.js 22 and npm
- Docker Desktop or Docker Engine with Compose
- Access to a PostgreSQL-compatible local database through Docker Compose

Create a local environment file and start the database:

```bash
cp .env.example .env
make infra-up
```

The repository's Python environment is `.venv`; activate it with
`source .venv/bin/activate` when working on backend code.

## High-level architecture

The platform is organized as a modular application with clear ownership
boundaries:

```text
Browser client (React/TypeScript)
        |
        v
REST API (FastAPI) ---- PostgreSQL (system of record)
        |
        +---- Redis-backed workers (workflow and event processing)
        |
        +---- Search integration (added behind a service boundary)
```

The frontend owns presentation, client state, and API integration. The backend
owns authentication, API routes, domain services, persistence models, workers,
and database migrations. Database migrations remain under `backend/migrations/`.
Backend and frontend tests stay with their owning application; workflows that
cross both applications belong under `tests/e2e/`.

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

## Contribution and branching conventions

1. Create a focused branch from `main` using `feature/<ticket-id>` (for example,
   `feature/EF-001`). If the ticketing system requires the ticket ID as the
   branch name, `EF-001` is also accepted.
2. Keep commits focused and use imperative descriptions, such as
   `Add workflow status endpoint`.
3. Add or update tests with behavior changes. Do not mark placeholder test
   structure as passing test coverage.
4. Open a pull request against `main`, describe the change and validation, and
   wait for CI before merging.
5. Do not commit secrets, local `.env` files, generated build output, or local
   database state.

## Architectural decisions and trade-offs

| Decision | Rationale | Trade-off |
| --- | --- | --- |
| Modular backend layers (`api`, `services`, `models`, `schemas`) | Keeps HTTP handling, business rules, persistence, and API contracts separate | Requires explicit interfaces and some additional wiring |
| PostgreSQL as the system of record | Strong transactions, relational integrity, and mature operational tooling | Schema changes require migrations and careful rollout planning |
| Asynchronous workers for long-running workflows | Prevents long jobs from blocking API requests and supports retries | Adds queue operations, observability, and eventual-consistency concerns |
| Docker Compose for local services | Provides a reproducible developer setup without requiring cloud infrastructure | Local behavior can differ from production orchestration |
| Kubernetes and Terraform for deployment | Supports repeatable, scalable infrastructure and environment separation | Increases platform complexity and operational overhead |
| Application-local tests with a shared E2E location | Preserves ownership and fast feedback while allowing complete user-flow tests | Cross-application tests require coordinated fixtures and environments |
