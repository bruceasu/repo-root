# CODEX.md

Follow `AGENTS.md` first.

## Codex Execution Rules for FastAPI

### Always use planning mode first for:
- new endpoints
- request/response schema changes
- auth changes
- async behavior changes
- dependency/config changes
- refactors across multiple modules

Prefer `/plan` before implementation.

### Before editing
Identify:
- routers affected
- service/use-case modules affected
- schemas/models affected
- repositories/clients affected
- tests affected
- config/settings affected

### Approval required before:
- dependency changes
- auth/security changes
- config/env changes
- schema/migration changes
- async execution model changes
- deployment/runtime changes

### Validation preference
Prefer:
```bash
./scripts/verify.sh
```

Otherwise:
```bash
ruff check .
ruff format --check .
mypy .
pytest
```

## Done means:
- behavior implemented
- tests updated
- contract/config impacts called out
- validation reported
- docs updated if needed