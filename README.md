# dotfiles-claude

My `~/.claude` config: settings, statusline, hooks, commands and a handful of my own skills.

## Third-party skills I use (not vendored here)

- [mattpocock/skills](https://github.com/mattpocock/skills): diagnose, grill-me, grill-with-docs, handoff, improve-codebase-architecture, prototype, setup-matt-pocock-skills, tdd, to-issues, to-prd, triage, write-a-skill, zoom-out, caveman
- [lexler/skill-factory](https://github.com/lexler/skill-factory): ai-patterns, align, approval-tests, bdd-with-approvals, collaborative-design, creating-hooks, creating-process-files, event-modeling, git-worktrees, hexagonal-architecture, launching-agent-teams, nullables, refactoring, refactoring-team, refinement-loop, using-uv, writing-bash-scripts, writing-statuslines

## Statusline

`statusline.sh` wraps the [oh-my-claudecode](https://github.com/Yeachan-Heo/oh-my-claudecode) HUD (`~/.claude/hud/omc-hud.mjs`) and adds a `ctx:<N>k` context-size segment. Needs OMC installed, plus `jq` and `node`.
