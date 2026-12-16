#!/bin/bash
# Validates that every TODO comment in the given files follows the TODO NUKEM format.
# Usage: check-todos.sh <file>...   Exit 0 = all valid, 1 = violations found, 2 = usage error.
set -e

PRIORITY='(low|medium|high)'
TYPE='(feature|fix)'
CONTEXT='(design|doc|test|perf|lang|sec|update|optimize|review)'
META='\[(tbd|docs|block-commit|(scope|ticket|until|assignee|author|version): [^]]+)\]'
PATTERN="TODO: \[${PRIORITY}\] \[${TYPE}\] \[${CONTEXT}\] [^[ ][^[]*( ${META})*[[:space:]]*(\*/|-->)?[[:space:]]*$"

if [ "$#" -eq 0 ]; then
  echo "Usage: $(basename "$0") <file>..." >&2
  exit 2
fi

violations=0
for file in "$@"; do
  if [ ! -f "$file" ]; then
    echo "File not found: $file" >&2
    exit 2
  fi
  while IFS= read -r match; do
    line="${match#*:}"
    if [[ ! $line =~ $PATTERN ]]; then
      echo "$file:$match"
      violations=$((violations + 1))
    fi
  done < <(grep -nE '\b(TODO|FIXME|HACK|XXX)\b' "$file" || true)
done

if [ "$violations" -gt 0 ]; then
  echo "Found $violations TODO comment(s) not following TODO NUKEM." >&2
  exit 1
fi
