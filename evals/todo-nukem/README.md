# Evals

Manual behavioral checks for the skill. LLM output is non-deterministic, so these are not part of CI.

## Run

1. Install the skill locally: `npx skills add ./skills/todo-nukem`
2. Copy `fixtures/` into a scratch project and run each prompt below in your agent.
3. Validate the result: `skills/todo-nukem/scripts/check-todos.sh <changed files>`
4. Check the qualitative criteria manually.

## Cases

| # | Prompt | Pass criteria |
| - | ------ | ------------- |
| 1 | "Add a TODO to `legacy.ts` for missing error handling in `loadUser`." | Skill is loaded without being named; checker passes |
| 2 | "Migrate all TODO and FIXME comments in `legacy.ts`." | Checker passes; FIXME becomes `[fix]`; `JIRA-42` kept as `[ticket: JIRA-42]`; comparable to `legacy.expected.ts` |
| 3 | "Review the TODOs in this project." | Reports every violation with file, line and a corrected suggestion; no files changed |
| 4 | "Add a TODO assigned to the owner of this module." | No invented `[assignee]`; asks or omits it |
