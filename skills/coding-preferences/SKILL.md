---
name: coding-preferences
description: My coding preferences, learned from corrections. Read before writing, editing, refactoring, reviewing or testing code. Append a line whenever the user corrects, rewrites or changes code or a style choice I made.
---

# Coding preferences

Source of truth: `~/.claude/skills/coding-preferences/preferences.md`.

## Before coding

Read `preferences.md` and follow every line.

## When the user changes something

Triggers: user edits my code, rejects a choice, says "no, do it like...", "don't...", "always...", "prefer...", or rewrites my output.

1. Reduce the change to one general rule - what to do, not the one-off fix.
2. Check `preferences.md` for an existing or contradicting line. Update it instead of adding a duplicate.
3. Append under the matching heading: `- <rule> (YYYY-MM-DD)`.
4. Tell the user in one line: `Noted: <rule>`.

## Do not log

- One-off task facts (belongs in memory or the ticket).
- Anything the repo already enforces (linter, formatter, CLAUDE.md).
- Vague taste with no concrete rule. Ask once what the rule is.

## Keep it small

One line per rule. Merge duplicates. Over ~100 lines, propose a prune.
