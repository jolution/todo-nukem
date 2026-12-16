# AGENTS.md

Guidance for AI coding agents working in this repository.

- Read [CONTRIBUTING.md](CONTRIBUTING.md) for structure, commands and conventions, and follow it.
- Write TODO comments with the [todo-nukem skill](skills/todo-nukem/SKILL.md).
- Validate changes with `npm run test:skill` and `npm run validate:skill`.
- When changing the specification, keep `README.md`, `skills/todo-nukem/` and `check-todos.sh` in sync.
- Never put dev files (tests, evals, fixtures) into `skills/todo-nukem/`.
