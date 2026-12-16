# Display and tooling

## Emoji decoration (editor only, never in source)

| Key | Emoji | Key | Emoji | Key | Emoji |
| --- | --- | --- | --- | --- | --- |
| `[low]` | 🟩 | `[feature]` | ✨ | `[design]` | 🎨 |
| `[medium]` | 🔶 | `[fix]` | 🐛 | `[doc]` | 📝 |
| `[high]` | 🔴 | | | `[test]` | 🧪 |
| | | | | `[perf]` | 🚀 |
| | | | | `[lang]` | 🌐 |
| | | | | `[sec]` | 🛡️ |
| | | | | `[update]` | 🔄️ |
| | | | | `[optimize]` | 🛠️ |
| | | | | `[review]` | 👀 |

Meta: `[tbd]` 💬, `[scope]` 🎯, `[ticket]` 🎫, `[until]` 📅, `[assignee]` 👤, `[author]` ✍️, `[version]` 🔖, `[docs]` 📚, `[block-commit]` ⛔.

Display mode is configured in `.todonukem.json` (project) or `.todonukem-local.json` (local, takes precedence): `"displayMode": "emoji" | "text" | "emoji-text"`.

## Tooling
- VS Code extension: https://github.com/jolution/todo-nukem-vscode
- ESLint rule: https://github.com/jolution/eslint-plugin-todo-nukem

## `[block-commit]` with lefthook

```yaml
pre-commit:
  commands:
    block-commit-check:
      run: |
        MARKER="[block-commit]"
        if grep -lF "$MARKER" {staged_files} 2>/dev/null; then
          echo "⛔ Commit blocked: resolve all TODOs marked '$MARKER'"
          grep -HnF "$MARKER" {staged_files}
          exit 1
        fi
```
