# Claude instructions

Read [AGENTS.md](AGENTS.md) — it is the single source of truth for operating in
and on this repo. Claude-specific notes only:

- `misc/git-guardrails-claude-code` and `productivity/claude-handoff` are
  Claude Code-specific; skip them on other harnesses.
- When these skills say "sub-agent", use the Task/Agent tool with the
  `general-purpose` type unless a skill names another.
- Keep skill invocations by their bare folder name (e.g. `/tdd`); resolve
  against the host's available-skills list if it namespaces them.
