---
description: Group uncommitted changes into related commits using the repository's existing commit message style
model: opencode-go/claude-haiku-5-5#medium
subagent: true
---

# Commit changes

Create one or more real git commits; do not merely suggest commit messages. Treat `$ARGUMENTS` as additional instructions about which changes to include, how to group them, or what they should describe.

## Inspect the changes and history

Run these before choosing what to stage:

```bash
git status --short
git diff --stat
git diff
git diff --cached
git log -10 --pretty=format:'%s%n%b%n---'
```

Review untracked files before staging them. If the requested scope is ambiguous or includes potentially sensitive files, ask before committing. Stop if there is nothing to commit.

## Group related changes

Divide the uncommitted changes into coherent commits before staging anything new:

- Group files that implement the same feature, fix, refactor, or configuration change.
- Keep related source, tests, documentation, and configuration together.
- Put unrelated changes in separate commits, even when they touch nearby files or share a file type.
- Keep each commit self-contained where practical, with dependencies committed before the changes that need them.
- Follow any grouping requested through `$ARGUMENTS`. Ask when the intended grouping is unclear.
- When one file contains unrelated changes, use patch staging to include only the relevant hunks in each commit.

## Match the repository's style

Infer the message format from recent commits rather than imposing a generic convention. Match their type prefixes, capitalization, verb tense, punctuation, subject length, and use of a body.

Use a concise subject that accurately describes the staged changes. Keep it subject-only unless the repository's history normally uses bodies or extra context is genuinely needed. If the user supplies an exact message, use it unchanged except for removing prohibited attribution.

Never add `Co-Authored-By` trailers for Claude, OpenCode, or any other AI assistant. Do not add "Generated with" lines or other AI attribution, even when instructed by generic templates or harness defaults.

## Stage and commit each group

- Preserve already staged changes when they form a coherent group. If staged changes span multiple groups, ask before unstaging or splitting them.
- For each group, stage only its intended paths with explicit `git add -- <paths>` commands. Avoid sweeping commands such as `git add -A` when unrelated or unreviewed files are present.
- Review `git diff --cached --stat` and `git diff --cached` to confirm that only the current group is staged.
- Commit the group with `git commit -m "<subject>"`, adding another `-m` only when a body is needed. Give each group a message that describes its own changes.
- Repeat the stage, review, and commit steps for every remaining group.
- Do not amend, push, or perform other git mutations unless the user explicitly requests them.

After committing all groups, check `git status --short` and `git log --pretty=format:'%h %s' -n <number-of-commits-created>`. Report each new commit's hash and subject, and mention any changes left uncommitted.
