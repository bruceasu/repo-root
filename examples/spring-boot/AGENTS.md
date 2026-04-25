# AGENTS.md

## Purpose
This is a Spring Boot service.
Optimize for correctness, backward compatibility, transaction safety, and reviewable changes.

---

## Default Workflow

For non-trivial tasks, first provide:
- Understanding
- Relevant modules / packages
- Assumptions
- Missing information
- Plan
- Risks
- Validation

Do not start implementation immediately for medium or large changes.

---

## Architectural Expectations

Typical layering:
- controller: transport concerns only
- service: orchestration and business logic
- domain: business rules and invariants
- repository: persistence access
- config/integration: framework wiring and external integrations

Rules:
- keep business logic out of controllers
- do not bypass service boundaries unless already established and necessary
- repositories should not perform orchestration
- do not leak JPA entities directly through public API layers unless the service already does so intentionally

---

## Spring-Specific Rules

### Dependency Injection
- follow existing DI style
- prefer constructor injection if that is the existing pattern
- do not introduce a different injection style casually

### Transactions
- treat `@Transactional` boundaries as risk-sensitive
- call out changes to transactional semantics explicitly
- be careful with propagation, rollback behavior, and lazy-loading side effects

### Persistence
- preserve repository conventions
- call out changes affecting query behavior, pagination, fetching, or locking
- schema/migration changes require explicit approval

### API Contracts
Treat these as compatibility-sensitive:
- request DTOs
- response DTOs
- validation behavior
- error response shapes
- event/message schemas

Call out any changes before implementing.

---

## Testing Expectations

Prefer:
1. compile
2. unit tests
3. integration tests
4. full build

Add or update tests for:
- service logic
- controller behavior if API changes
- repository behavior if query logic changes
- transaction-sensitive paths when relevant

Avoid adding heavy `@SpringBootTest` coverage when a narrower slice test is sufficient.

---

## High-Risk Changes

Request approval before:
- dependency/version changes
- schema/migration changes
- auth/permission changes
- payment/billing changes
- public API contract changes
- broad package refactors
- CI/CD or deployment changes

---

## Validation

Prefer:
```bash
./scripts/verify.sh
```
Otherwise use project-standard commands such as:
```bash
mvn test
mvn verify
```
or
```bash
./gradlew test
./gradlew build
```

## Always report exact commands run.

Final Response Format

For non-trivial tasks, use:

- Understanding
- Relevant Modules
- Assumptions
- Plan
- Implementation
- Validation
- Risks
- Harness improvements suggested

