---
name: claude-handoff
description: Hand the current conversation off to a fresh background agent that picks up the work immediately.
argument-hint: "What will the next session be used for?"
disable-model-invocation: true
---

Write a handoff summary as in `/handoff` (same rules: suggested-skills section, reference artifacts by path, redact secrets — the summary becomes the agent's prompt). Instead of saving it, launch a background agent seeded with it:

```
claude --bg --name "<descriptive name>" "<handoff summary>"
```

Always pass a descriptive `--name` (e.g. `"Fix login bug"`) — it labels the job list, session picker, and terminal title. It starts in the current working directory and returns immediately; the user manages it with `claude agents`.
