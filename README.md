# agent-skills

My Claude Code setup: skills + global `CLAUDE.md`, portable to any machine.

## Install on a new machine

```bash
gh repo clone veermshah/agent-skills ~/agent-skills
```

Windows (PowerShell):
```powershell
powershell -ExecutionPolicy Bypass -File ~/agent-skills/install.ps1
```

macOS / Linux / Git Bash:
```bash
~/agent-skills/install.sh
```

Add `-SkipBrowser` / `--skip-browser` to skip installing the agent-browser CLI + Chrome. Restart Claude Code afterwards.

## Save changes back

After adding or editing skills on any machine:
```bash
~/agent-skills/sync.sh
```

## Cloud sessions (claude.ai/code)

Cloud sessions start on a fresh machine. Either copy the skills you want into that project's `.claude/skills/`, or have the session's setup run `./install.sh --skip-browser` after cloning this repo.

## What's in here

| Area | Skills | Source |
|---|---|---|
| Planning | brainstorming, writing-plans, executing-plans, grill-me, prototype, research | obra/superpowers, mattpocock/skills |
| Building | test-driven-development, subagent-driven-development, dispatching-parallel-agents, using-git-worktrees | obra/superpowers |
| Debugging | systematic-debugging, diagnosing-bugs, triage | obra/superpowers, mattpocock/skills |
| Verification | verification-before-completion, webapp-testing, agent-browser | obra/superpowers, anthropics/skills, vercel-labs/agent-browser |
| Review & ship | requesting-code-review, receiving-code-review, finishing-a-development-branch, pr, improve-codebase-architecture | obra/superpowers, mattpocock/skills |
| Web & misc | frontend-design, web-design-guidelines, vercel-react-best-practices, mcp-server-builder, teach, find-skills | anthropics/skills, vercel-labs, mattpocock/skills |
| Writing | humanizer, caveman, ultracave, megacave | blader/humanizer, JuliusBrussee/caveman (both adapted) |
| Open source | ai-assisted-oss-contribution | mine |

Upstream updates: `npx skills update -g`, then `./sync.sh`.

## Personal skills stay out

This repo is meant to be shareable. `sync.sh` skips any skill whose name ends in `-for-veer` and every name in `.private-skills`, so skills that carry personal details (job search rules, inbox addresses) never get pushed here.

## Licenses

Most skills here are copies or adaptations of other people's work. See [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) for each source and its license.
