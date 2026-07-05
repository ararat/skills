---
name: setup-skills
description: Configure this repo for the engineering skills — issue tracker, triage label vocabulary, and domain doc layout. Run once before first use.
disable-model-invocation: true
---

# Setup Skills

Scaffold the per-repo config the engineering skills assume. Prompt-driven: explore, present, confirm, write.

## 1. Explore

Read what exists — don't assume: `git remote -v`; `AGENTS.md`/`CLAUDE.md` at root (any `## Agent skills` section?); `CONTEXT.md`/`CONTEXT-MAP.md`; `docs/adr/`; `docs/agents/` (prior output of this skill?); `.scratch/` (sign of a local tracker).

## 2. Decide, one section at a time

Present each decision with a one-paragraph explainer, the detected default, and the options. Wait for an answer before the next.

**A — Issue tracker.** Where issues live; `to-issues`, `to-prd`, `triage`, and `wayfinder` read/write it. Propose GitHub if the remote points there, GitLab for GitLab hosts; otherwise offer: GitHub (`gh`), GitLab (`glab`), local markdown (`.scratch/<feature>/`), or Other (user describes the workflow in a paragraph; record verbatim). See [trackers.md](trackers.md) for each tracker's operations.

**B — Triage labels.** Map the seven canonical roles (`bug`, `enhancement`; `needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`) onto label strings this tracker actually uses. Offer to create missing labels where the CLI supports it.

**C — Domain docs.** Single context (`CONTEXT.md` + `docs/adr/` at root) or multiple (`CONTEXT-MAP.md` pointing at per-context files). Default: single.

## 3. Write

- `docs/agents/issue-tracker.md` — chosen tracker, its operations (create/read/comment/label/close, and wayfinding: child issues, blocking, frontier query), and the label mapping table from B.
- Append an `## Agent skills` section to `AGENTS.md` (create if absent) pointing at `docs/agents/issue-tracker.md` and naming the doc layout from C. Mirror into `CLAUDE.md` only as a pointer, never a copy.

**Done when:** `docs/agents/issue-tracker.md` exists, the label mapping covers all seven roles, and `AGENTS.md` points to it.
