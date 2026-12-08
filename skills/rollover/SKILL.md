---
name: rollover
model: haiku
description: End a long session and continue in a fresh one via handoff. Use when the user says "rollover", "new session", "fresh session", "session is getting long", "context is big", or "handoff and restart".
argument-hint: "What will the next session be used for?"
---

Every extra turn re-reads the whole context, so do this in as few turns as possible: no confirmation question (invoking the skill is the intent), no commentary between steps.

1. Invoke the `handoff` skill (pass any arguments). Note the absolute path of the file it writes.
2. Collect session state in one command:

```bash
f=$(ls ~/.claude/projects/*/"$CLAUDE_CODE_SESSION_ID".jsonl | head -1)
grep '"type":"custom-title"' "$f" | tail -1 | sed -E 's/.*"customTitle":"([^"]*)".*/\1/'
grep '"type":"agent-color"' "$f" | tail -1 | sed -E 's/.*"agentColor":"([^"]*)".*/\1/'
git rev-parse --abbrev-ref HEAD 2>/dev/null
pwd
```

Output lines in order: name, color, branch, cwd. Any of the first three may be empty.

3. Build the new-terminal command. Drop `-n "<name>"` if no name. Escape any `"` in the name. If a branch exists, add `on branch <branch>` to the prompt. Do not pass `--model`: the default is already sonnet.

```
cd <cwd> && claude -n "<name>" "Read <handoff path> and continue from it on branch <branch>"
```

4. Copy that command to the clipboard with `pbcopy` (printf, no trailing newline).
5. Reply with only this, filled in. Drop the `/color` line if no color:

```
/exit
<the command from step 3>
/color <color>
```

Say line 1 goes in this session, line 2 is already on the clipboard for a new terminal, line 3 goes in the new session once it starts (no CLI flag sets color).
