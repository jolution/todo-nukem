#!/usr/bin/env bats

setup() {
  REPO_DIR="$(cd "$BATS_TEST_DIRNAME/../.." && pwd)"
  SKILL_DIR="$REPO_DIR/skills/todo-nukem"
  SKILL_FILE="$SKILL_DIR/SKILL.md"
  TMP="$(mktemp -d)"
}

teardown() {
  rm -rf "$TMP"
}

@test "should have a name matching the skill directory" {
  run grep -E "^name: $(basename "$SKILL_DIR")$" "$SKILL_FILE"
  [ "$status" -eq 0 ]
}

@test "should only contain examples following the convention" {
  awk '/^```/{in_block=!in_block; next} in_block && /TODO: \[/' "$SKILL_FILE" \
    | grep -v '\[priority\]' > "$TMP/examples.txt"
  [ -s "$TMP/examples.txt" ]
  run "$SKILL_DIR/scripts/check-todos.sh" "$TMP/examples.txt"
  [ "$status" -eq 0 ]
}

@test "should list the same classification keys as the README" {
  readme="$REPO_DIR/README.md"
  for key in low medium high feature fix design doc test perf lang sec update optimize review; do
    grep -q "\`\[$key\]\`" "$readme"
    grep -q "\`\[$key\]\`" "$SKILL_FILE"
  done
}

@test "should pass all eval fixtures marked as expected output" {
  run "$SKILL_DIR/scripts/check-todos.sh" "$REPO_DIR"/evals/todo-nukem/fixtures/*.expected.*
  [ "$status" -eq 0 ]
}
