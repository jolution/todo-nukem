#!/usr/bin/env bats

setup() {
  REPO_DIR="$(cd "$BATS_TEST_DIRNAME/../.." && pwd)"
  SKILL_DIR="$REPO_DIR/skills/todo-nukem"
  SCRIPT="$SKILL_DIR/scripts/check-todos.sh"
  TMP="$(mktemp -d)"
}

teardown() {
  rm -rf "$TMP"
}

write() {
  printf '%s\n' "$@" > "$TMP/file.ts"
}

@test "should fail with usage error when no file is given" {
  run "$SCRIPT"
  [ "$status" -eq 2 ]
  [[ "$output" == *"Usage"* ]]
}

@test "should fail with usage error when file does not exist" {
  run "$SCRIPT" "$TMP/missing.ts"
  [ "$status" -eq 2 ]
}

@test "should pass for a file without TODOs" {
  write "const a = 1;"
  run "$SCRIPT" "$TMP/file.ts"
  [ "$status" -eq 0 ]
}

@test "should pass for valid TODOs in different comment styles" {
  write \
    "// TODO: [low] [feature] [optimize] Improve caching strategy" \
    "# TODO: [high] [fix] [sec] Escape user input [scope: UserRepository]" \
    "/* TODO: [medium] [fix] [update] Handle empty arrays [ticket: TDN-456] */" \
    "<!-- TODO: [low] [feature] [doc] Add usage section -->" \
    "// TODO: [high] [feature] [test] Add unit tests [tbd] [block-commit]"
  run "$SCRIPT" "$TMP/file.ts"
  [ "$status" -eq 0 ]
}

@test "should report plain TODO and FIXME comments" {
  write "// TODO: fix this" "// FIXME broken"
  run "$SCRIPT" "$TMP/file.ts"
  [ "$status" -eq 1 ]
  [[ "$output" == *"file.ts:1:"* ]]
  [[ "$output" == *"file.ts:2:"* ]]
}

@test "should report unknown keys" {
  write "// TODO: [urgent] [feature] [test] Add tests"
  run "$SCRIPT" "$TMP/file.ts"
  [ "$status" -eq 1 ]
}

@test "should report misordered classification blocks" {
  write "// TODO: [feature] [low] [test] Add tests"
  run "$SCRIPT" "$TMP/file.ts"
  [ "$status" -eq 1 ]
}

@test "should report missing description" {
  write "// TODO: [low] [feature] [test]"
  run "$SCRIPT" "$TMP/file.ts"
  [ "$status" -eq 1 ]
}

@test "should report unknown meta blocks" {
  write "// TODO: [low] [feature] [test] Add tests [priority: 1]"
  run "$SCRIPT" "$TMP/file.ts"
  [ "$status" -eq 1 ]
}

@test "should report emojis instead of keys" {
  write "// TODO: 🟩 ✨ 🧪 Add tests"
  run "$SCRIPT" "$TMP/file.ts"
  [ "$status" -eq 1 ]
}
