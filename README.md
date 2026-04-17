# touch-memory

Claude Code skill：智能记忆管理，自动判断写入个人/项目/team 三层记忆，下次对话立即生效。

## 一句话安装

在 Claude Code 对话框粘贴：

```
请帮我安装 touch-memory skill：bash -c "$(curl -fsSL https://raw.githubusercontent.com/zhoushoujianwork/skill-touch-memory/main/install.sh)"
```

或直接在终端运行：

```bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/zhoushoujianwork/skill-touch-memory/main/install.sh)"
```

---

## 实现原理

Claude Code 有三个官方自动加载的记忆位置：

| 层级 | 路径 | 加载时机 |
|------|------|---------|
| 个人全局 | `~/.claude/CLAUDE.md` | 每次对话自动加载 |
| 项目个人 | `~/.claude/projects/<slug>/memory/MEMORY.md` | 官方自动加载（前 200 行） |
| 项目 team | `<repo>/CLAUDE.md` + `.claude/memory/*.md` | CLAUDE.md 引用后自动加载，可 commit 共享 |

touch-memory skill 的核心是**智能路由**：识别记忆内容的语义，自动决定写入哪一层，无需用户手动指定路径。写入后下次对话 Claude 立即感知，无需重启。

---

## 使用示例

### 手动触发

```
用户：记住，这个项目的数据库端口是 5433 不是默认的 5432
AI：✓ 已记住（项目记忆）
    位置：~/.claude/projects/github.com-user-repo/memory/MEMORY.md
    下次对话自动生效
```

```
用户：全局记住，我写代码注释习惯用中文
AI：✓ 已记住（个人全局）
    位置：~/.claude/CLAUDE.md
    下次对话自动生效
```

```
用户：团队约定，禁止直接 push main，必须走 PR
AI：✓ 已记住（team 共享）
    位置：.claude/memory/constraints.md
    ⚠️ 这会被 commit 进 repo，团队所有人可见，记得提交这个文件
```

### AI 主动识别

```
用户：不对，我们不用 gorm，用 pgx
AI：好的，这个值得记住。要把"这个项目使用 pgx 而不是 gorm"保存为项目记忆吗？
用户：是的
AI：✓ 已记住（项目记忆）
```

---

## 三层记忆说明

**个人全局**（`~/.claude/CLAUDE.md`）
- 个人偏好、习惯、工作方式
- 跨所有项目生效

**项目个人**（`~/.claude/projects/<slug>/memory/MEMORY.md`）
- 项目相关的个人笔记、临时决策
- 只对自己可见，不进 repo

**项目 team 共享**（`<repo>/.claude/memory/*.md`）
- 团队约定、架构决策、禁止操作
- commit 进 repo，团队所有人的 Claude 都能感知

---

## 更新

```bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/zhoushoujianwork/skill-touch-memory/main/install.sh)"
```
