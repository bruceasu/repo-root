# AGENTS.md

## Purpose
This is a FastAPI service example.
Use this file for project-local rules only.

## Load Order
1. root `AGENTS.md`
2. root `CODEX.md`
3. this file
4. `../../prompts/core/*.md`
5. `../../prompts/domains/python-service.md`
6. one matching file from `../../prompts/task-modes/`

## Project Boundaries
- `app/routers`: HTTP transport only
- `app/services`: business logic
- `app/repositories` or clients: persistence and external integrations
- `app/schemas` or models: request and response contracts
- `app/config`: settings and environment handling

## Keep Stable
- request and response shapes
- validation behavior
- settings and secret-loading patterns
- async, timeout, and retry behavior

## Validation
Prefer `./scripts/verify.sh`.
Otherwise use the project-standard commands such as:
- `ruff check .`
- `ruff format --check .`
- `mypy .`
- `pytest`
