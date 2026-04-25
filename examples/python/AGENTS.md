# AGENTS.md

## Purpose
This is a FastAPI service.
Optimize for explicit behavior, typed interfaces, safe config handling, and reviewable changes.

---

## Default Workflow

For non-trivial tasks, first provide:
- Understanding
- Relevant modules
- Assumptions
- Missing information
- Plan
- Risks
- Validation

Do not begin implementation immediately for medium or large changes.

---

## Architectural Expectations

Typical layering:
- routers: HTTP transport only
- services/use-cases: business logic
- repositories/clients: persistence or external integrations
- schemas/models: request/response and internal typed models
- config: settings and environment handling

Rules:
- keep business logic out of routers
- do not mix HTTP concerns with persistence/integration logic
- preserve module boundaries
- prefer explicit request/response schemas

---

## FastAPI / Python-Specific Rules

### Typing
- preserve and extend type hints where the project uses them
- do not remove useful type hints without reason

### Schemas
- treat pydantic models and response formats as compatibility-sensitive
- call out changes to validation behavior explicitly

### Config and Secrets
- preserve existing settings patterns
- do not hardcode secrets
- environment/config changes require explicit explanation

### Async
- treat async behavior as risk-sensitive
- explicitly call out changes to async execution, retries, timeouts, or concurrency behavior

### Dependencies
Changes to dependency files require approval:
- pyproject.toml
- requirements.txt
- lockfiles

---

## Testing Expectations

Prefer:
1. format
2. lint
3. typecheck
4. unit tests
5. API/integration tests

Add or update tests for:
- service logic
- router behavior if contract changes
- validation and error handling
- serialization/deserialization
- async paths when relevant

---

## High-Risk Changes

Request approval before:
- dependency changes
- auth/security changes
- schema/migration changes
- config/env changes
- async/concurrency changes
- deployment/CI changes
- broad refactors

---

## Validation

Prefer:
```bash
./scripts/verify.sh
```

Otherwise use repository-standard tooling such as:
```bash
ruff check .
ruff format --check .
mypy .
pytest
```

Always report exact commands run.


## Final Response Format

For non-trivial tasks, use:

- Understanding
- Relevant Modules
- Assumptions
- Plan
- Implementation
- Validation
- Risks
- Harness improvements suggested

