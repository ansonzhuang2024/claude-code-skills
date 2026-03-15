[English](README.md)

# Claude Code Skills 合集

一套用于 [Claude Code](https://claude.ai/code) 的自定义 Skill——基于提示词驱动的自动化工具，覆盖个人效率、学术研究和职业发展场景。

## Skills 列表

### 📔 diary
**日记润色 & 保存**

将粗糙的日记草稿润色成风格统一、适合 Blog 阅读的完整日记，并自动保存为 Word 文档。文风：中英夹杂、理性内省、充满烟火气。

**触发方式：** 用户提供日记草稿，或说"帮我润色日记"。

---

### 🎯 interview-deep-prep
**基于工作文档的深度面试准备**

不止依赖简历，而是解析用户上传的工作文件（PPT、Word、Excel），从中提取可直接引用的具体案例、量化数据和专业话术，与目标岗位 JD 交叉映射，生成深度面试准备材料。

**触发方式：** "帮我基于这份PPT/文档/表格准备面试"、"我有工作文件想结合JD出题"。

核心产出：
- JD × 文档交叉映射表
- 高概率面试问答（附文档素材引用）
- 核心数字弹药清单
- 老场景→新场景迁移话术模板
- 面试前必做功课清单
- 主动反问清单

---

### 📚 literature-review
**学术文献综述（中文规范版）**

多源检索（CNKI、Semantic Scholar、OpenAlex、arXiv），按 GB/T 7714-2015 标准撰写中文文献综述，自动输出 Markdown、Word、PDF 三个版本。

**触发方式：** "文献综述"、"调研文献"、"写综述"、`/literature-review <主题>`。

---

### 💾 skill-snapshot
**Skill 版本控制（GitHub 私有仓库）**

为 `~/.claude/skills/` 下的技能创建版本快照，存储于 GitHub 私有仓库，支持保存、恢复、对比和列举操作，使用 Git Tag 管理版本。

**触发方式：** "快照"、"保存技能"、"回退技能"、`/skill-snapshot <命令>`。

命令：`init` · `scan` · `save` · `restore` · `list` · `diff`

---

## 安装方式

克隆或复制任意 skill 目录到 `~/.claude/skills/`：

```bash
git clone https://github.com/ansonzhuang/claude-code-skills.git
cp -r claude-code-skills/<skill-name> ~/.claude/skills/
```

Claude Code 会自动识别 `~/.claude/skills/` 下的所有 skill。

## 目录结构

```
~/.claude/skills/
├── diary/
│   └── SKILL.md
├── interview-deep-prep/
│   └── SKILL.md
├── literature-review/
│   ├── SKILL.md
│   └── scripts/
└── skill-snapshot/
    ├── SKILL.md
    └── scripts/
```

## License

MIT
