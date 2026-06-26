# AGENTS.md

## Purpose
This is a Spring Boot service example.
Use this file for project-local rules only.

## Load Order
1. root `AGENTS.md`
2. root `CODEX.md`
3. this file
4. `../../prompts/core/*.md`
5. `../../prompts/domains/java-spring.md`
6. one matching file from `../../prompts/task-modes/`

## Project Boundaries
- controllers: transport only
- services: business logic and orchestration
- repositories: persistence access
- DTOs: request and response contracts
- config: framework wiring and integrations

## Keep Stable
- request and response contracts
- validation behavior
- transaction boundaries
- dependency injection style

## Validation
Prefer `./scripts/verify.sh`.
Otherwise use the project-standard commands such as:
- `mvn test`
- `mvn verify`
