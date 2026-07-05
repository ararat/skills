---
name: obsidian-vault
description: Search, create, and manage notes in the user's Obsidian vault with wikilinks and index notes. Use to find, create, or organize Obsidian notes.
---

# Obsidian Vault

**Vault location:** set once per machine in this file or in `AGENTS.md` (e.g. `/mnt/d/Obsidian Vault/AI Research/`). If unset, ask and offer to record it.

## Conventions

- Mostly flat at root — organisation by links and **index notes** (`<Topic> Index.md`: just a list of `[[wikilinks]]`), never folders.
- **Title Case** note names; `[[wikilinks]]` for all links; related/dependency links at the bottom of each note.
- A note is a unit of learning — one idea, self-contained.

## Workflows

- **Search**: by filename `find "$VAULT" -name "*.md" | grep -i keyword`; by content `grep -rl keyword "$VAULT" --include="*.md"`.
- **Create**: Title Case filename → write the unit of learning → `[[wikilinks]]` to related notes at the bottom → add it to the relevant index note (create the index if a topic has 3+ notes and none exists).
- **Backlinks**: `grep -rl "\[\[Note Title\]\]" "$VAULT"`.
- **Find indexes**: `find "$VAULT" -name "*Index*"`.
