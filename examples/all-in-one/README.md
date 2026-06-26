这是一个推荐的多语言 monorepo 模板。

```text
repo/
  AGENTS.md
  CODEX.md
  prompts/
    core/
    repo-types/
    domains/
    task-modes/
  .github/
    copilot-instructions.md
    pull_request_template.md
  tasks/
    TASK_TEMPLATE.md

  services/
    order-java/
      AGENTS.md
      CODEX.md
      scripts/
        verify.sh
      src/
      pom.xml

    billing-python/
      AGENTS.md
      CODEX.md
      scripts/
        verify.sh
      app/
      tests/
      pyproject.toml

    gateway-go/
      AGENTS.md
      CODEX.md
      scripts/
        verify.sh
      cmd/
      internal/
      go.mod
```

要点：

- 根目录文件负责通用原则和路由
- 各服务目录负责项目级特殊规则
- `prompts/` 负责复用的小 prompt 资产
- 离代码越近的文件优先级越高
- 正常情况下只装载 `core + 1 repo-type + 1 domain + 1 task-mode`
- 跨服务改动要先分阶段规划，再分别验证
