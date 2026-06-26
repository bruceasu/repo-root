#!/usr/bin/env bash
set -euo pipefail

required_files=(
  "AGENTS.md"
  "CODEX.md"
  "README.md"
  "prompts/README.md"
  "prompts/core/universal-principles.md"
  "prompts/core/communication.md"
  "prompts/core/validation.md"
  "prompts/core/context-loading.md"
  "prompts/repo-types/monorepo.md"
  "prompts/domains/python-service.md"
  "prompts/domains/python-cli.md"
  "prompts/domains/java-spring.md"
  "prompts/domains/go-service.md"
  "prompts/domains/go-cli.md"
  "prompts/domains/prompt-authoring.md"
  "prompts/task-modes/bugfix.md"
  "prompts/task-modes/feature-dev.md"
  "prompts/task-modes/code-review.md"
  "prompts/task-modes/debugging.md"
  "prompts/task-modes/test-work.md"
  "prompts/task-modes/docs-work.md"
  "prompts/task-modes/risky-change.md"
  ".github/copilot-instructions.md"
)

required_dirs=(
  "python"
  "java"
  "go"
  "examples/python"
  "examples/spring-boot"
  "examples/go"
  "examples/all-in-one"
)

echo "[verify] required files"
for file in "${required_files[@]}"; do
  if [[ ! -f "$file" ]]; then
    echo "missing file: $file"
    exit 1
  fi
done

echo "[verify] required directories"
for dir in "${required_dirs[@]}"; do
  if [[ ! -d "$dir" ]]; then
    echo "missing directory: $dir"
    exit 1
  fi
done

echo "[verify] template structure looks good"
