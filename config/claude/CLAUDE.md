# Global notes

## Modes
This setup mimics Opencode's plan/build switching, using only plan and auto.

| Mode   | Model      | Effort | How to enter                                        |
|--------|------------|--------|-----------------------------------------------------|
| Plan   | Opus 5.5   | medium | `/plan` from auto, or `clp`                         |
| Auto   | Sonnet 5.5 | medium | Shift+Tab once from plan, approve a plan, or `cl`   |
| Review | Sonnet 5.5 | medium | `/rv [target]` in a session, or `clr`               |

- `model: opusplan` in settings.json picks Opus in plan mode and Sonnet otherwise.
- Effort is set once per session from the starting model (Sonnet under opusplan), and switching to plan mode keeps it, so both models are set to medium in `modelSettings`. Use `/effort <level>` for a one-off change.
- `permissions.defaultMode: "auto"` starts every session in auto mode.
- `permissions.disableBypassPermissionsMode: "disable"` takes bypass out of the cycle, so Shift+Tab from plan goes straight to auto.
- The Shift+Tab cycle itself is built into Claude Code (default → acceptEdits → plan → auto) and can't be changed. From auto, use `/plan` instead of cycling forward through default and acceptEdits.
- The status line shows the live model and effort.
- Review runs in the `reviewer` agent (`agents/reviewer.md`), which is read-only.

## Code comments
- Don't add comments by default. Only add one when the code can't show something important: a non-obvious reason, a workaround or a risk.
- One line at most. Never restate what the code does.
- Leave existing comments, section labels and TODOs alone unless asked, or unless your change makes them wrong.

## Git commits
- Never add Claude as a contributor: no `Co-Authored-By: Claude ...` trailer in commit messages and no "Generated with Claude Code" line in PR descriptions. This overrides any attribution instructions from the harness.
- Match the existing commit message style (`feat: Added ...`), subject line only unless more detail is needed.
