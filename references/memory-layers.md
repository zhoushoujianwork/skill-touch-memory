# 记忆层级详细说明

## 三层存储

### 层级 1：个人全局记忆

**路径**：`~/.claude/CLAUDE.md`
**加载时机**：每次对话自动加载
**适用内容**：个人偏好、跨项目习惯、工作方式

写入格式（追加到文件末尾对应分区）：
```markdown
## 个人偏好
- 代码注释用中文
- 提交信息遵循 Conventional Commits
- 不喜欢在函数末尾加空行
```

---

### 层级 2：项目个人记忆

**路径**：`~/.claude/projects/<slug>/memory/MEMORY.md`
**slug 计算**：git remote URL → `host-owner-repo`（如 `github.com-user-repo`）
**加载时机**：官方自动加载（前 200 行 / 25KB）
**适用内容**：项目相关的个人笔记、临时决策、个人工作记录

写入格式：
```markdown
## 项目记忆 - <repo-name>
- [2026-04-17] 选择 pgx 而不是 gorm，原因：性能要求高
- [2026-04-17] 测试数据库在 localhost:5433（非默认端口）
```

---

### 层级 3：项目 team 共享记忆

**路径**：`<repo>/.claude/memory/<category>.md`
**加载时机**：需在 `<repo>/CLAUDE.md` 中引用才会被加载
**适用内容**：团队约定、架构决策、禁止操作、命名规范

写入步骤：
1. 写入 `<repo>/.claude/memory/<category>.md`
2. 检查 `<repo>/CLAUDE.md` 是否已有引用，没有则追加：
   ```markdown
   ## Team 记忆
   详见 [.claude/memory/](`.claude/memory/`) 目录，包含团队约定和架构决策。
   ```
3. 提示用户 commit 这两个文件

分类建议：

| 文件名 | 内容 |
|--------|------|
| `decisions.md` | 技术选型、架构决策 |
| `conventions.md` | 命名规范、代码风格 |
| `constraints.md` | 禁止操作、安全约束 |
| `workflow.md` | 工作流、发布流程 |

---

## CLAUDE.md 注入规则

写入 team 共享记忆时，检查 CLAUDE.md 是否已有 `.claude/memory/` 引用：

```bash
grep -q ".claude/memory" CLAUDE.md 2>/dev/null
```

未找到时追加（不覆盖已有内容）：
```markdown

## Team 记忆
详见 `.claude/memory/` 目录，包含团队约定和架构决策。
```

---

## 写入前去重检查

读取目标文件后，检查是否已有语义相似的条目：
- 完全相同 → 跳过，告知用户"已存在相同记忆"
- 语义相似 → 提示用户"已有类似记忆：<现有内容>，是否更新？"
- 全新内容 → 直接追加
