---
name: todo-nukem
description: "Write, convert and review TODO comments following the TODO NUKEM convention (`TODO: [priority] [type] [context] <description> [meta]`). Use whenever adding a TODO/FIXME comment, when asked to normalize or migrate existing TODOs, or when auditing TODOs in a codebase."
license: See LICENSE in https://github.com/jolution/todo-nukem
---

# TODO NUKEM

Every TODO comment in code MUST follow this format:

```
TODO: [priority] [type] [context] <description> [optional meta]
```

Use the comment syntax of the host language (`//`, `#`, `--`, `<!-- -->`, `/* */`, …). Never write emojis into source code; emojis are only an editor decoration.

## Required classification blocks (exactly 3, in this order)

| Block    | Allowed keys                                                                                   | Default     |
| -------- | ---------------------------------------------------------------------------------------------- | ----------- |
| Priority | `[low]`, `[medium]`, `[high]`                                                                  | `[low]`     |
| Type     | `[feature]`, `[fix]`                                                                           | `[feature]` |
| Context  | `[design]`, `[doc]`, `[test]`, `[perf]`, `[lang]`, `[sec]`, `[update]`, `[optimize]`, `[review]` | —           |

Choosing values:
- **Priority**: `[high]` = broken behavior, security or data-loss risk, release blocker; `[medium]` = should be done soon; `[low]` = nice to have.
- **Type**: `[fix]` for wrong/broken behavior (typical former `FIXME`, `BUG`, `HACK`), otherwise `[feature]`.
- **Context**: pick the most specific one. Use `[review]` only if no other context fits.

## Optional meta blocks (after the description)

| Key                       | Meaning                                                 |
| ------------------------- | ------------------------------------------------------- |
| `[tbd]`                   | Needs discussion (category is already clear)            |
| `[scope: ComponentName]`  | Affected scope                                          |
| `[ticket: TDN-123]`       | Linked ticket                                           |
| `[until: 2025-Q1]`        | Deadline (English format, quarter or ISO date)          |
| `[assignee: Name]`        | Responsible person                                      |
| `[author: Name]`          | Author                                                  |
| `[version: v1]`           | Version                                                 |
| `[docs]`                  | Documentation related                                   |
| `[block-commit]`          | Must be resolved before commit (needs a git hook)       |

Only add meta blocks backed by real information. Never invent tickets, names or dates.

## Formatting rules

1. `TODO:` (uppercase, colon), one space, then the three classification blocks separated by single spaces.
2. Description in English, imperative, concise.
3. Meta blocks follow the description, each `[key: value]` or `[flag]`, separated by single spaces.
4. One TODO per comment line.

## Examples

```ts
// TODO: [low] [feature] [optimize] Improve caching strategy
// TODO: [medium] [fix] [update] Handle edge case for empty arrays [ticket: TDN-456]
// TODO: [high] [feature] [test] Add unit tests for new service [block-commit]
```

```py
# TODO: [high] [fix] [sec] Escape user input before building the SQL query [scope: UserRepository]
```

## Workflows

### Writing a new TODO
Apply the format above directly. If priority/type are unclear, use the defaults `[low] [feature]`.

Use the requested `[author: Name]` if given. Otherwise, in personal workspaces only, run `git config --get user.name` once per target repo per chat. Reuse the name for `[author: Name]`. Without a name, omit the block.

### Migrating existing TODOs
Preserve existing authors; do not infer missing ones.

1. Search for `TODO`, `FIXME`, `HACK`, `XXX`, `BUG` comments that do not match the format.
2. Derive priority, type and context from the wording and surrounding code; map `FIXME`/`BUG`/`HACK` to `[fix]`.
3. Keep the original intent; translate the description to English if needed; preserve existing ticket references as `[ticket: …]`.
4. Mark uncertain classifications with `[tbd]` instead of guessing silently, and report them to the user.

### Reviewing TODOs
Report every TODO that violates the format (missing/unknown/misordered blocks, non-English text, emojis in source) with file, line and a corrected suggestion. Highlight all `[high]` and `[block-commit]` items.

## Verifying

After writing or migrating TODOs, run `scripts/check-todos.sh <changed files>` (bash) from this skill directory and fix every reported line.

## Further reference
- Emoji display mapping and `[block-commit]` hook example: [references/display-and-tooling.md](references/display-and-tooling.md)
- Specification: https://github.com/jolution/todo-nukem
