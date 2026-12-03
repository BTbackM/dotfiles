---
name: rv
description: Review mode. Run a read-only code review (Sonnet, medium effort) of the current diff, or of a branch, PR number or paths passed as arguments.
argument-hint: "[path | branch | PR#]"
context: fork
agent: reviewer
---

Review the following target: $ARGUMENTS

If the target is empty, review the uncommitted changes in the working tree.
