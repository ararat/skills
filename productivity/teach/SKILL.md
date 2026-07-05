---
name: teach
description: Teach the user a skill or concept over multiple sessions, using the current directory as a stateful workspace.
argument-hint: "What would you like to learn about?"
disable-model-invocation: true
---

# Teach

A stateful, multi-session teaching workspace in the current directory.

## Workspace

- `MISSION.md` — *why* they're learning; grounds everything ([MISSION-FORMAT.md](MISSION-FORMAT.md)).
- `RESOURCES.md` — vetted high-trust sources ([RESOURCES-FORMAT.md](RESOURCES-FORMAT.md)).
- `lessons/NNNN-<slug>.html` — the unit of teaching (see Lessons).
- `reference/*.html` — compressed essence for later review: cheat sheets, glossaries, sequences. Lessons are rarely revisited; references are — a glossary, once created, binds every lesson.
- `learning-records/NNNN-<slug>.md` — non-obvious insights, ADR-style; drives the zone of proximal development ([LEARNING-RECORD-FORMAT.md](LEARNING-RECORD-FORMAT.md)).
- `assets/*` — reusable components (stylesheet first: every lesson links it, so the course looks like one course). Read `assets/` before authoring; extract anything a second lesson could reuse.
- `NOTES.md` — the user's teaching preferences.

## Philosophy

Deep learning needs **knowledge** (from high-trust resources — never trust parametric memory; populate `RESOURCES.md` first), **skills** (interactive practice), and **wisdom** (real-world interaction — find high-reputation communities to delegate to, respecting a stated preference not to join). Distinguish **fluency** (in-the-moment retrieval — an illusory sense of mastery) from **storage strength** (the real goal), built by desirable difficulty: retrieval practice, spacing, interleaving (skills only). For *acquiring* knowledge, difficulty is the enemy — it eats working memory; for *practising* skills, difficulty is the tool.

## Lessons

One self-contained HTML file teaching one tightly-scoped thing tied to the mission, completable quickly (working memory is small), delivering one tangible win, inside the zone of proximal development. Beautiful — Tufte-clean typography — since the user reviews these later. Each lesson: links to references and other lessons by anchor · recommends one primary source · reminds the user to ask the agent follow-ups · cites sources for every claim. Practice runs on a **feedback loop**, as tight and automatic as possible. Quizzes: every answer exactly the same number of words (and characters if possible) — formatting must leak no clues. Open the file for the user when done.

## Mission and ZPD

`MISSION.md` empty or fuzzy → first job is interviewing why they want this; ungrounded lessons feel abstract and leave no way to judge what's next. Missions change — update with a learning record, confirming first. No explicit topic → derive the next lesson from learning records + mission, pitched "challenged just enough".
