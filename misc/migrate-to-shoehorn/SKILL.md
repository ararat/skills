---
name: migrate-to-shoehorn
description: Migrate test files from `as` type assertions to @total-typescript/shoehorn. Use when the user mentions shoehorn, wants to replace `as` in tests, or needs partial test data.
---

# Migrate to Shoehorn

`shoehorn` passes partial data in tests while keeping TypeScript happy. **Test code only** — never production.

| Replace | With | For |
|---|---|---|
| `as Type` | `fromPartial({...})` | partial data that still type-checks |
| `as unknown as Type` | `fromAny({...})` | intentionally wrong data (keeps autocomplete) |
| — | `fromExact({...})` | force the full object (swap to fromPartial later) |

1. Ask which test files have problem `as` assertions, and whether intentionally-wrong data is needed.
2. `npm i -D @total-typescript/shoehorn`.
3. Find candidates: `grep -rn " as [A-Z]" --include="*.test.ts" --include="*.spec.ts"`.
4. Replace per the table; add imports (`import { fromPartial, fromAny } from "@total-typescript/shoehorn"`).
5. Typecheck to verify. The big win: a 20-property `Request` fixture becomes `fromPartial({ body: { id: "123" } })`.
