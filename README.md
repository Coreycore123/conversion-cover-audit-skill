# Conversion Cover Audit Skill

一个用于判断「转化型封面」信息层级是否匹配传播目标的 agent skill。

它的目的不是帮用户直接改封面，而是帮助用户先看清楚：当前封面实际在传播什么，是否和声明的传播目标一致，避免执行者陷入「自我表达」「只追求好看」「品牌调性压过用户关联」。

## Compatible Agents

This skill uses the standard `SKILL.md` directory format and can be installed into:

- Codex: `~/.codex/skills/conversion-cover-audit`
- Claude Code: `~/.claude/skills/conversion-cover-audit`
- OpenClaw: `~/.openclaw/skills/conversion-cover-audit`
- WorkBuddy: `~/.workbuddy/skills/conversion-cover-audit`
- Generic agent runtimes: `~/.agents/skills/conversion-cover-audit`

OpenClaw documents skills as directories containing at least `SKILL.md` under `~/.openclaw/skills/<skill-name>/SKILL.md`: https://openclawcn.com/en/docs/agent/skills/

## What It Does

The skill follows a strict judgment flow:

1. Ask the user for the current cover.
2. Identify visible information and hierarchy.
3. Report what the cover is actually communicating.
4. Ask the user to state the main communication goal.
5. Judge whether the cover's visible hierarchy matches that goal.
6. Give judgment only by default, not optimization suggestions.

It is designed for:

- Recruitment covers
- Activity posters
- Lottery or giveaway posters
- Trial class / signup covers
- Consultation or lead-generation covers
- Product / service conversion covers

It is not the main framework for IP opinion covers whose goal is stance, persona, controversy, or cognitive suspense.

## Directory Structure

```text
conversion-cover-audit-skill/
├── conversion-cover-audit/
│   ├── SKILL.md
│   └── agents/
│       └── openai.yaml
├── install.sh
├── LICENSE
└── README.md
```

## Install

### Codex

```bash
git clone https://github.com/Coreycore123/conversion-cover-audit-skill.git
mkdir -p ~/.codex/skills
cp -R conversion-cover-audit-skill/conversion-cover-audit ~/.codex/skills/conversion-cover-audit
```

### Claude Code

```bash
git clone https://github.com/Coreycore123/conversion-cover-audit-skill.git
mkdir -p ~/.claude/skills
cp -R conversion-cover-audit-skill/conversion-cover-audit ~/.claude/skills/conversion-cover-audit
```

### OpenClaw

```bash
git clone https://github.com/Coreycore123/conversion-cover-audit-skill.git
mkdir -p ~/.openclaw/skills
cp -R conversion-cover-audit-skill/conversion-cover-audit ~/.openclaw/skills/conversion-cover-audit
```

### WorkBuddy

```bash
git clone https://github.com/Coreycore123/conversion-cover-audit-skill.git
mkdir -p ~/.workbuddy/skills
cp -R conversion-cover-audit-skill/conversion-cover-audit ~/.workbuddy/skills/conversion-cover-audit
```

### Install Script

```bash
git clone https://github.com/Coreycore123/conversion-cover-audit-skill.git
cd conversion-cover-audit-skill
./install.sh codex
./install.sh claude
./install.sh openclaw
./install.sh workbuddy
./install.sh agents
```

## Usage Examples

```text
Use $conversion-cover-audit to judge whether this activity poster's information hierarchy matches my recruitment goal.
```

```text
用 conversion-cover-audit 测试这张封面。先识别当前信息层级，再问我主要传播目标，最后只给判断，不给建议。
```

```text
这张封面目标是通过抽奖提升活动热度。Use $conversion-cover-audit to judge whether the current hierarchy supports that goal.
```

## Output

Default output has two stages.

Stage 1:

- 当前封面信息提取
- 当前信息层级判断
- 初步判断
- 询问主要传播目标

Stage 2:

- 目标校验结果
- 当前封面实际在传播什么
- 用户声明目标
- 一致性判断
- 偏差点
- 风险

## License

MIT License
