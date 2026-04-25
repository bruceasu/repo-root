# CODEX.md

Follow `AGENTS.md` first.

## Codex Execution Rules for Spring Boot

### Always use planning mode first for:
- new endpoints
- service logic changes
- transaction changes
- schema changes
- event/message contract changes
- refactors across multiple packages

Prefer `/plan` before implementation.

### Before editing
Identify:
- controller(s) affected
- service(s) affected
- repository/entities affected
- DTOs/contracts affected
- tests affected

### Approval required before:
- changing dependency versions
- adding libraries
- changing migrations/schema
- changing auth/security/payment logic
- changing deployment or runtime config

### Validation preference
Prefer:
```bash
./scripts/verify.sh
```
Otherwise:
```bash
mvn test && mvn verify
```
or
```bash
./gradlew test && ./gradlew build
```

## Done means:
- behavior implemented
- tests updated
- contract impacts called out
- validation reported
- docs updated if needed

