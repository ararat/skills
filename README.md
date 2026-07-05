# Skills

A curated, rewritten skill library for coding agents: Matt Pocock's engineering
flow married to Every's compound-engineering ideas, compressed for low context
use and predictable execution. See [NOTICE.md](NOTICE.md) for attribution and
[LICENSE](LICENSE) for terms.

Every skill follows one house format: frontmatter (`name`, `description`,
`disable-model-invocation` where user-invoked), a short imperative body,
checkable completion criteria, and reference files only where a branch
genuinely needs them. Validate the repo any time with
`scripts/skill-lint.sh`.

## The main flow

Idea → `/grill-with-docs` → `/to-prd` → `/to-issues` → `/implement` (drives
`/tdd`, closes with `/code-review`) → `/commit-pr` → `/compound-learnings`.
Run it hands-off with `/pipeline`, or ask `/navigate` which skill fits.

## Index

### engineering/
| Skill | What it does |
|---|---|
| [navigate](engineering/navigate/SKILL.md) | Router: which skill or flow fits your situation |
| [setup-skills](engineering/setup-skills/SKILL.md) | One-time repo config: tracker, labels, doc layout |
| [grill-with-docs](engineering/grill-with-docs/SKILL.md) | Relentless interview that writes ADRs + glossary as it goes |
| [to-prd](engineering/to-prd/SKILL.md) | Conversation → PRD on the tracker |
| [to-issues](engineering/to-issues/SKILL.md) | PRD → tracer-bullet vertical-slice issues |
| [implement](engineering/implement/SKILL.md) | Build from a PRD/issue, test-first, reviewed, committed |
| [tdd](engineering/tdd/SKILL.md) | Red→green discipline at pre-agreed seams |
| [code-review](engineering/code-review/SKILL.md) | Two-axis review: Standards and Spec, in parallel sub-agents |
| [diagnosing-bugs](engineering/diagnosing-bugs/SKILL.md) | Feedback-loop-first diagnosis for hard bugs |
| [domain-modeling](engineering/domain-modeling/SKILL.md) | Sharpen domain language; CONTEXT.md + ADRs |
| [codebase-design](engineering/codebase-design/SKILL.md) | Deep-module vocabulary and principles |
| [improve-codebase-architecture](engineering/improve-codebase-architecture/SKILL.md) | Survey deepening opportunities as a visual report |
| [prototype](engineering/prototype/SKILL.md) | Throwaway code that answers one design question |
| [research](engineering/research/SKILL.md) | Background agent reads primary sources, leaves a cited file |
| [resolving-merge-conflicts](engineering/resolving-merge-conflicts/SKILL.md) | Intent-preserving conflict resolution |
| [triage](engineering/triage/SKILL.md) | State machine over incoming issues and external PRs |

### compound/ — adapted from Every's compound engineering
| Skill | What it does |
|---|---|
| [compound-learnings](compound/compound-learnings/SKILL.md) | Capture solved problems so the next occurrence costs minutes |
| [pipeline](compound/pipeline/SKILL.md) | Hands-off: plan → issues → implement → simplify → review → PR → learnings |
| [brainstorm](compound/brainstorm/SKILL.md) | Divergent WHAT-exploration before grilling the HOW |
| [simplify-code](compound/simplify-code/SKILL.md) | Behaviour-preserving tidy pass (reuse/quality/efficiency) |
| [worktree](compound/worktree/SKILL.md) | Isolated git worktrees, detection-first |
| [commit-pr](compound/commit-pr/SKILL.md) | Clean commits, honest PR descriptions |
| [resolve-pr-feedback](compound/resolve-pr-feedback/SKILL.md) | Judge review threads centrally, fix what's real |

### writing/
[writing-fragments](writing/writing-fragments/SKILL.md) (explore — mine raw fragments) ·
[writing-shape](writing/writing-shape/SKILL.md) (exploit — grow an article block by block) ·
[writing-beats](writing/writing-beats/SKILL.md) (exploit — a journey of beats, choose-your-own-adventure)

### productivity/
[grilling](productivity/grilling/SKILL.md) ·
[grill-me](productivity/grill-me/SKILL.md) ·
[handoff](productivity/handoff/SKILL.md) ·
[claude-handoff](productivity/claude-handoff/SKILL.md) ·
[loop-me](productivity/loop-me/SKILL.md) ·
[wayfinder](productivity/wayfinder/SKILL.md) ·
[teach](productivity/teach/SKILL.md) ·
[writing-great-skills](productivity/writing-great-skills/SKILL.md)

### misc/
[git-guardrails-claude-code](misc/git-guardrails-claude-code/SKILL.md) ·
[setup-pre-commit](misc/setup-pre-commit/SKILL.md) ·
[migrate-to-shoehorn](misc/migrate-to-shoehorn/SKILL.md) ·
[scaffold-exercises](misc/scaffold-exercises/SKILL.md) (assumes ai-hero course tooling) ·
[wizard](misc/wizard/SKILL.md)

### personal/
[edit-article](personal/edit-article/SKILL.md) ·
[obsidian-vault](personal/obsidian-vault/SKILL.md)

## Getting started

1. Copy or symlink the categories you want into your agent's skills directory.
2. In each repo you'll work in, run `/setup-skills` once.
3. Start with `/navigate` when unsure; `/pipeline` when confident.
