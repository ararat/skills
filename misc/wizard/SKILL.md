---
name: wizard
description: Generate an interactive bash wizard that walks a human through a manual procedure — third-party setup, one-off migration, A→B transition — opening URLs, capturing values, confirming each step, writing .env files and GitHub secrets.
disable-model-invocation: true
---

# Wizard

A **wizard** is a bash script that walks a human step by step through a procedure tedious to do by hand and tedious to re-explain to an AI: opens each URL, says exactly what to click and copy, captures values, writes them where they belong, confirms at every stage, shows what's left.

The UX is solved by [template.sh](template.sh) — progress with time-remaining, confirmation gates, cross-platform URL opening (incl. WSL), hidden secret entry, idempotent `.env` upserts, `gh secret`/`gh variable` writes, closing summary. **Your job is only to scope the procedure and author its stages.** The library above the `STAGES` marker is identical in every wizard — never hand-edit it. Wizards are ephemeral by default (scratch or `scripts/`, deleted when done); commit only when the user wants a repeatable setup path.

## 1. Scope

Read the repo first — don't ask cold. Setup: `.env*`, `README`, `docker-compose*`, framework config, `.github/workflows/*` (every `secrets.*`/`vars.*` reference is a value the wizard must produce). Migration: current state, target state, the irreversible actions between. Show the ordered stage list with each stage's captured values; confirm. **Done when** every stage is named in order and every value has (a) where the human gets it, (b) where it's written (`.env`, GitHub secret, both, nowhere), (c) secret or public.

## 2. Map each journey

Per stage, the precise human path: "Dashboard → Developers → API keys → Reveal test key → copy". Don't know the current UI? Say so and ask or check docs — never invent steps. **Done when** every stage traces to instructions a stranger could follow.

## 3. Author

Copy `template.sh` to the target; replace the example stage with one `stage` per step in dependency order, using the helpers (`stage`, `say`/`step`, `open_url`, `ask`/`ask_secret`, `write_env`, `set_secret`/`set_var`, `pause`/`confirm`); set `TOTAL_STAGES` and `TOTAL_MINUTES` honestly. Hold the bar: open the URL before asking for its value; `ask_secret` for secrets; `write_env` every persisted value; `set_secret` only what CI needs; `confirm` before anything irreversible; one focused task per stage (each clears the screen).

## 4. Verify and hand off

`bash -n`; `shellcheck` if available; `chmod +x`. Don't run it end-to-end (it opens browsers and blocks on input) — trace statically: every scoped value is captured and lands where step 1 said; every `set_secret` name matches a `secrets.*` reference in CI. Tell the user how to run it; if repeatable, commit and link from the README.
