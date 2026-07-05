# Tracker operations

Record the chosen tracker's operations in `docs/agents/issue-tracker.md` using this vocabulary.

## GitHub (`gh`)

- Create: `gh issue create --title T --body B --label L`
- Read: `gh issue view N --comments` · List: `gh issue list --label L`
- Comment: `gh issue comment N --body B` · Label: `gh issue edit N --add-label L`
- Close: `gh issue close N`
- Wayfinding: child issues via task-list references in the map body; blocking via "Blocked by #N" list at the top of a ticket body plus the map's task list; frontier = open, unassigned, no unresolved blockers. Claim = assign yourself.

## GitLab (`glab`)

- Create: `glab issue create -t T -d B -l L` · Read: `glab issue view N`
- Comment: `glab issue note N -m B` · Close: `glab issue close N`
- Wayfinding: native blocking links (`glab api` on issue links); frontier = open, unassigned, unblocked. Claim = assign yourself.

## Local markdown

Issues live at `.scratch/<feature>/NNNN-<slug>.md` with frontmatter:

```yaml
---
title: ...
labels: [bug, needs-triage]
status: open   # open | closed
assignee: ""
blocked_by: [] # issue numbers
---
```

- Create = write next-numbered file. Comment = append `## Comment <date>`. Close = `status: closed`.
- Frontier = `status: open`, empty assignee, all `blocked_by` closed. Claim = set assignee.

## Other

Record the user's one-paragraph workflow description verbatim, then express each operation above in its terms as best you can, marking gaps explicitly.
