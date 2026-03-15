[中文文档](README_CN.md)

# Claude Code Skills Collection

A collection of custom skills for [Claude Code](https://claude.ai/code) — prompt-driven automation tools that extend Claude's capabilities for personal productivity, academic research, and career development.

## Skills

### 📔 diary
**Personal Diary Polishing & Saving**

Transforms rough diary drafts into polished, blog-ready entries saved as Word documents. Applies a consistent tone — bilingual (Chinese/English), introspective, grounded in everyday life — and auto-saves to a local `.docx` file.

**Trigger:** When user provides a diary draft or says "polish my diary entry".

---

### 🎯 interview-deep-prep
**Document-Augmented Deep Interview Preparation**

Goes beyond resume-based prep. Parses user-uploaded work files (PPT, Word, Excel) to extract concrete cases, quantitative data, and professional talking points aligned with a target job description.

**Trigger:** "Help me prepare for an interview based on this PPT/doc/spreadsheet", "I have work files and want to prep for an interview".

Key outputs:
- JD × Document cross-reference mapping table
- High-probability interview Q&A with document citations
- Quantitative data arsenal extracted from files
- Old-to-new-context transfer scripts
- Pre-interview study checklist
- Questions to ask the interviewer

---

### 📚 literature-review
**Academic Literature Review (Chinese Standard)**

Searches multi-source academic databases (CNKI, Semantic Scholar, OpenAlex, arXiv) and writes a structured literature review following GB/T 7714-2015 citation standards. Outputs Markdown, Word, and PDF.

**Trigger:** "文献综述", "调研文献", "literature review", `/literature-review <topic>`.

---

### 💾 skill-snapshot
**Skill Version Control via GitHub**

Creates versioned snapshots of skills stored in a private GitHub repository. Supports save, restore, diff, and list operations with Git tags.

**Trigger:** "快照", "snapshot", "保存技能", `/skill-snapshot <command>`.

Commands: `init` · `scan` · `save` · `restore` · `list` · `diff`

---

## Installation

Clone or copy any skill directory into `~/.claude/skills/`:

```bash
git clone https://github.com/ansonzhuang/claude-code-skills.git
cp -r claude-code-skills/<skill-name> ~/.claude/skills/
```

Claude Code automatically discovers skills placed in `~/.claude/skills/`.

## Structure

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
