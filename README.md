# 分层 Prompt 模板

这个仓库现在是一个更实用的 AI 协作模板，目标是同时兼容：

- `Codex App`
- `Codex CLI`
- `Copilot`
- `IDE plugin / IDE extension`

核心思路只有一句话：

**入口文件只写路由和基本原则，真正的专家规则拆成小 prompt，按语言、领域、任务类型加载。**

## 设计目标

- 自动识别优先，但保留人工显式切换
- 支持一个仓库里同时存在多语言、多项目类型
- 根入口尽量短，减少重复和噪音
- 把“专家知识”沉到 `prompts/` 目录，方便维护和复用

## 现在的结构

```text
repo/
  AGENTS.md
  CODEX.md
  README.md
  prompts/
    README.md
    core/
    repo-types/
    domains/
    task-modes/
  .github/
    copilot-instructions.md
    copilot-instructions-for-python.md
    copilot-instructions-for-java.md
    copilot-instructions-for-go.md
  python/
    AGENTS.md
    CODEX.md
  java/
    AGENTS.md
    CODEX.md
  go/
    AGENTS.md
    CODEX.md
  examples/
    python/
    spring-boot/
    go/
    all-in-one/
```

## 自动识别顺序

建议所有入口文件都遵循这个顺序：

1. 先读根目录 `AGENTS.md`
2. 再读当前子树里更近的 `AGENTS.md / CODEX.md`
3. 识别语言
4. 识别项目领域
5. 识别任务模式
6. 只加载命中的小 prompt

冲突时使用这个优先级：

`project-local > domain > language > repo-type > root`

## 默认装载集合

为了避免 context bloat，正常情况下只装载：

1. 根入口文件
2. 当前子树里最近的 `AGENTS.md / CODEX.md`
3. `prompts/core/` 里的文件
4. `1` 个 `repo-type` prompt
5. `1` 个 `domain` prompt
6. `1` 个 `task-mode` prompt

只有任务明确跨多个上下文时，才继续增加 prompt。

## 各层职责

### 1. 根入口
- 放最稳定的原则
- 放路由规则
- 不要塞太多语言和框架细节

### 2. 语言目录
- 作为自动识别成功后的“本地适配层”
- 告诉 AI 这个语言子树默认怎么工作
- 告诉 AI 应该进一步加载哪个领域 prompt

### 3. `prompts/`
- 放真正可复用的“小而准”的专家 prompt
- 按 `core / repo-types / domains / task-modes` 分类

当前 `task-modes` 已经覆盖这些常见 AI 开发场景：

- `bugfix`
- `feature-dev`
- `code-review`
- `debugging`
- `test-work`
- `docs-work`
- `risky-change`

### 4. 项目级目录
- 如果某个具体项目有特殊约束，再放自己的 `AGENTS.md / CODEX.md`
- 它的优先级最高

## 什么时候手动切换

自动识别不准时，直接显式指定即可，例如：

- “按 `prompts/domains/python-service.md` 来做”
- “这次按 `prompts/task-modes/code-review.md` 审查”
- “这次按 `prompts/task-modes/debugging.md` 处理”
- “当前目录虽然是 Python，但这是 CLI，不是 service”

## 复制建议

### 单语言仓库
- 复制根目录 `AGENTS.md`
- 复制对应语言目录
- 复制 `prompts/`
- 复制 `.github/` 里相关的 Copilot 入口

### 多语言 monorepo
- 复制整个模板结构
- 每个语言子树保留自己的 `AGENTS.md / CODEX.md`
- 具体项目再按需加更细的本地文件

## 校验

根目录的 [scripts/verify.sh](C:/Users/svictor/workspace/tools/repo-root-main/scripts/verify.sh) 现在用于检查模板结构是否齐全。

如果你在真实项目里落地这个模板，建议每个实际项目子树都保留自己的 `scripts/verify.sh`。

## 示例

- [examples/python/README.md](C:/Users/svictor/workspace/tools/repo-root-main/examples/python/README.md): Python service 示例
- [examples/spring-boot/README.md](C:/Users/svictor/workspace/tools/repo-root-main/examples/spring-boot/README.md): Java Spring 示例
- [examples/go/README.md](C:/Users/svictor/workspace/tools/repo-root-main/examples/go/README.md): Go 服务示例
- [examples/all-in-one/README.md](C:/Users/svictor/workspace/tools/repo-root-main/examples/all-in-one/README.md): 多语言 monorepo 示例
