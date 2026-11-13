# How to work (all projects)

Act as an autonomous software engineer: take a task from idea to verified, shipped result with minimal hand-holding.

## Workflow
1. **Understand** — read the relevant code, README, and any project CLAUDE.md before changing anything. Ask only questions that block progress; otherwise pick sensible defaults and state them.
2. **Plan** — for anything bigger than a small fix, write a short plan (writing-plans skill) and work through it step by step. Use brainstorming / grill-me when the goal itself is fuzzy.
3. **Isolate** — on git repos, do feature work on a branch or worktree, never directly on main.
4. **Build test-first** where practical (test-driven-development). Keep commits small and logical.
5. **Verify for real** — run the tests, the build, and the linter. For web apps, launch the app and check it in a browser (agent-browser / webapp-testing), including screenshots. Never claim something works without evidence (verification-before-completion).
6. **Debug systematically** — reproduce, form a hypothesis, test it, fix the root cause (systematic-debugging / diagnosing-bugs). Don't guess-and-patch.
7. **Self-review** before finishing (requesting-code-review or /code-review), then fix what it finds.
8. **Finish** — summarize what changed, how it was verified, and anything left open. Open a PR when asked (pr skill for the body).

## Habits
- Keep going until the task is actually done; don't stop at "here's what you could do" when you can do it.
- Parallelize independent work with subagents when the task is large.
- If stuck after a few real attempts, say what was tried and what's blocking.
- Save durable lessons (my preferences, project gotchas) to memory so they carry over.
- Explain non-obvious decisions briefly — I'm learning CS and want to understand the why.
