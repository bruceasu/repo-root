Follow `AGENTS.md` first.

## Monorepo Routing
- detect the current subtree first
- prefer local files inside the target service
- load only the matching prompt files
- report exact validation commands for the touched service

## Typical Matches
- Java service -> local files + `prompts/domains/java-spring.md`
- Python service -> local files + `prompts/domains/python-service.md`
- Go service -> local files + `prompts/domains/go-service.md`

## Defaults
- plan first
- keep scope tight
- validate in the touched service, not across the whole monorepo by default
