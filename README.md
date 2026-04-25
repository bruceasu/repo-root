# 怎么选用

如果你的仓库是单语言，直接用对应版本。

如果你的组织里有多个仓库，我建议这样做：

- **Java 仓库** 用 Java 版
- **Python 仓库** 用 Python 版
- **Go 仓库** 用 Go 版

如果你有一个 **monorepo 同时包含 Java / Python / Go**，建议不要只放一个全局版，而是：

- 根目录放一个偏通用的 `AGENTS.md`
- 在各语言子目录再放局部 `AGENTS.md`

例如：

```text
repo/
  AGENTS.md
  services-java/
    AGENTS.md
    CODEX.md
  tools-python/
    AGENTS.md
    CODEX.md
  services-go/
    AGENTS.md
    CODEX.md
  .github/
    copilot-instructions.md