# Contributing

Thanks for helping to improve TODO NUKEM! Missing a key or emoji? Open an [issue](https://github.com/jolution/todo-nukem/issues) or a pull request.

## Repository structure

| Path | Purpose |
| ---- | ------- |
| `README.md` | User documentation and source of truth for the specification |
| `skills/todo-nukem/` | Agent Skill shipped to users (only runtime files belong here) |
| `skills/todo-nukem/scripts/check-todos.sh` | Format checker used by the skill, CI and evals |
| `tests/skills/` | BATS tests for the skill and the checker |
| `evals/todo-nukem/` | Manual behavioral evals for the skill |
| `github-actions/pr-ticket-link/` | Deprecated action, moved to [todo-nukem-pr-ticket-link](https://github.com/jolution/todo-nukem-pr-ticket-link) |
| `resources/` | Logo, SVGs and demo GIFs |

## Prerequisites

- Node.js (for `npx`)
- [bats-core](https://github.com/bats-core/bats-core), e.g. `brew install bats-core`

## Commands

```bash
npm run test:skill      # BATS tests: checker, SKILL.md examples, README/skill key sync
npm run validate:skill  # validates the skill against the Agent Skills spec
```

## Changing the specification

When adding or changing blocks, keys, emojis or format rules, update together:

1. `README.md`
2. `skills/todo-nukem/SKILL.md`, `skills/todo-nukem/references/display-and-tooling.md` and `skills/todo-nukem-to-azure-ticket/SKILL.md` (emoji table)
3. The patterns in `skills/todo-nukem/scripts/check-todos.sh`

`npm run test:skill` fails if `README.md` and `SKILL.md` list different classification keys.

The checker flags every line containing a whole-word `TODO`, `FIXME`, `HACK` or `XXX`, including prose, so write such words only in TODO format.

## Developing the skill

- Keep `skills/todo-nukem/` free of dev files; everything in it is installed by `npx skills add`.
- Test locally in another project without pushing, using the local path (symlinked by default, so edits apply immediately):

  ```bash
  npx skills add /path/to/todo-nukem
  npx skills remove todo-nukem   # clean up
  ```

  Then start a new agent session and use the test prompt from the [README](README.md#ai-agent-skill) or the cases in [evals/todo-nukem](evals/todo-nukem/README.md).
- Evals call an LLM and are non-deterministic, so they are run manually and not in CI.

## Conventions

- **Commits:** [Angular Conventional Commits](https://github.com/angular/angular/blob/main/CONTRIBUTING.md#commit)
  - Format: `<type>(<scope>): <subject>`, optional body and footer
  - Types: `feat`, `fix`, `docs`, `style`, `refactor`, `perf`, `test`, `build`, `ci`, `chore`, `revert`
  - Subject: imperative, lowercase start, no trailing dot, max 72 chars; body wrapped at 72 chars
  - Footer: `[ticket: TDN-123]`, `BREAKING CHANGE: <description>`
- **TODO comments:** follow TODO NUKEM itself.
- **Shell scripts:** `#!/bin/bash` + `set -e`, executable (`chmod +x`), with BATS tests covering success, error and edge cases.
- **JavaScript files:** export functions and add Vitest tests in a `tests/` folder next to the file, mocking external dependencies.
- **Language:** all docs, examples and code comments in English.
