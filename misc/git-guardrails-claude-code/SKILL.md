---
name: git-guardrails-claude-code
description: Set up Claude Code hooks that block dangerous git commands (push, reset --hard, clean, branch -D, checkout/restore .) before execution. Use to prevent destructive git operations or add git safety hooks.
---

# Git Guardrails

A PreToolUse hook intercepts dangerous git commands: `git push` (all variants), `reset --hard`, `clean -f[d]`, `branch -D`, `checkout .` / `restore .`. Blocked commands show Claude a no-authority message.

1. **Ask scope**: this project (`.claude/settings.json`) or all projects (`~/.claude/settings.json`)?
2. **Install the hook**: copy [scripts/block-dangerous-git.sh](scripts/block-dangerous-git.sh) to `.claude/hooks/` (project) or `~/.claude/hooks/` (global); `chmod +x`.
3. **Register it** in the settings file under `hooks.PreToolUse` with matcher `Bash` and command `"$CLAUDE_PROJECT_DIR"/.claude/hooks/block-dangerous-git.sh` (project) or `~/.claude/hooks/block-dangerous-git.sh` (global). Merge into an existing array — never overwrite other settings.
4. **Customise**: ask whether to add or remove patterns; edit the copied script.
5. **Verify**: `echo '{"tool_input":{"command":"git push origin main"}}' | <script>` must exit 2 with a BLOCKED message on stderr.
