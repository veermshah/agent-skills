---
name: "ai-assisted-oss-contribution"
description: "Use when you want to contribute to an open-source repo (vLLM first) with Claude doing the coding: picking an issue, fixing it, testing, and preparing a PR you review and submit."
---

# AI-assisted open-source contribution

Goal: PRs that maintainers are glad to merge. A plausible-looking PR is cheap to make and expensive to review, so every PR must be worth more than its review time.

## Ground rules (never break)

- Claude never forks, comments, opens issues, opens PRs, requests reviews or replies to reviewers on the user's behalf. Claude prepares; the user posts.
- The user signs off commits themselves (`git commit -s`). The DCO sign-off certifies the work and is their act, never the agent's.
- The user writes the final PR description and every review reply in their own words, using Claude's evidence notes. (llama.cpp bans AI-written posts outright; others strongly prefer human-written.)
- Always disclose AI help: PR body checkbox or statement, plus a commit trailer if the project asks for one.
- Never invent functions, flags, config keys or test results. Never make CI green with skip, xfail, retries or looser tolerances.
- Fail closed: if the work turns out to be a duplicate, busywork, or not reproducible, stop and say so instead of opening a PR.

## Step 0: Read the project's own rules first

Before any code, read CONTRIBUTING.md, any AGENTS.md / CLAUDE.md / AI policy, the PR template and DCO/CLA requirements. Quote the rules that apply. If the repo ships its own agent skills (e.g. vLLM's `.agents/skills/pr-checklist`), use them. Policies change, so re-read each time; don't rely on memory.

## Workflow

1. **Pick an issue.** Claude shortlists 3 to 5 recent, reproducible, unassigned bugs with no linked PR, small enough for one PR and testable on the user's hardware. Skip "good first issue" tickets (meant for humans learning; LLVM bans AI on them). The user picks.
2. **Duplicate check.** Search the issue's comments and open PRs for the same fix. If one exists, stop.
3. **Claim.** Claude drafts notes for an issue comment (approach, why not a duplicate); the user posts it themselves.
4. **Reproduce.** Claude writes the repro and a failing test. The user runs GPU work on their own machine (Claude's cloud box has no GPU). Keep raw output.
5. **Fix.** Claude writes the smallest fix matching project style. The user reads every changed line and asks about anything unclear until they can defend it.
6. **Validate.** Lint/pre-commit, the new test failing on the base commit and passing with the fix, relevant existing tests, end-to-end run for user-visible bugs. Record exact commands, pytest summary lines with timings, and the commit SHA.
7. **Commit.** Claude prepares commits with any required AI trailer; the user signs off.
8. **PR.** Claude fills an evidence draft of the template; The user writes the final text, ticks the boxes, opens the PR.
9. **Review.** Claude explains reviewer comments and drafts code changes; the user replies and pushes. Answer every comment with a change or a reason.

## vLLM specifics

- AI-written code allowed; "pure code-agent PRs are not allowed" and agent-rule violations "can result in automatic banning." Rules live in AGENTS.md, tests/AGENTS.md, the contributing guide and the PR template.
- Run the repo's pr-checklist skill before any PR or re-review request; the template marks it mandatory for agents.
- Tick "AI assistance was used" in the template; add `Co-authored-by: Claude` above `Signed-off-by:` (vLLM's own example).
- PR description must cover: why it's not a duplicate, test commands and exact pytest summary with time, model eval results if output/accuracy/serving changes, AI disclosure.
- No one-off PRs for tiny edits (single typo, style tweak). Keep bug fixes under ~250 new lines; over 500 needs an RFC.
- Title tags like `[Bugfix][Frontend]`. Google Python style, 88-char lines, pre-commit must pass. Real objects in tests, not mocks; user-visible fixes need a regression test via `LLM` or the OpenAI server.
- Upstream CI won't run for outside contributors until a reviewer approves, so local validation carries the PR. Keep the branch zero commits behind main; allow edits by maintainers.
- Good fits for a 16 GB GPU: OpenAI-compatible server/frontend, tool-call and reasoning parsers, benchmarks, multimodal input handling, small-model bugs. Avoid kernels, MoE and distributed work at first.
- Setup: Python-only work with `uv venv --python 3.12` then `VLLM_USE_PRECOMPILED=1 uv pip install -e . --torch-backend=auto`. On Windows, use WSL2 (Blackwell GPUs need CUDA 12.8+). A Mac is CPU-only, fine for reading, lint and docs.
- Max 6 open PRs at once. Reviewers aim for 2 to 3 days; ping after 7 days or ask in #pr-reviews on vLLM Slack.
