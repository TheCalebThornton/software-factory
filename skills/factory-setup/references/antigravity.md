# Google Antigravity setup

Use this guide when running `factory-setup` in **Google Antigravity** (App, CLI, IDE, or Remote Agents).

## Where things live
- **Skill location:** `.agents/skills/factory-setup/` (workspace) or `~/.gemini/config/skills/factory-setup/` (global).
- **Persistent workspace rules:** `AGENTS.md` or `GEMINI.md` at the repository root (capped at 24 KB per file).
- **Custom agents / subagents:** `.agents/agents/<role>.md` (workspace) or `~/.gemini/config/agents/<role>.md` (global).
- **Discovery manifests (optional):** `.agents/skills.json` and `.agents/agents.json` for pointing at shared directories outside `.agents/`.
- **Paths:** prefer workspace-relative paths (or manifest entries) instead of hardcoded absolute paths if the project is used across machines or in Remote Agents.

## Setting up the team (step 4.5)
Create one Markdown file per approved role under `.agents/agents/<role>.md` (or `~/.gemini/config/agents/<role>.md`) with YAML frontmatter:

```yaml
---
name: dev
description: Implements assigned tickets with tests and opens pull requests with proof.
mainAgent: false
subagent: true
model: inherit
commandExecutionPolicy: sandbox
tools:
  - read_file
  - edit_file
  - write_file
  - run_command
  - send_message
---
```

Recommended role settings:
- **`lead`:** `mainAgent: true`, `subagent: false` (or `true`), and **omit write/edit tools** so the Lead cannot write code directly.
- **`dev` and builder specialties:** `subagent: true`, `mainAgent: false`, include write/edit tools and `run_command`. Use isolated workspaces (`branch` or `share` git worktrees) when running locally in parallel.
- **`qa` and review/audit specialties (`security-auditor`, `compliance`, `docs-auditor`, `architect`):** `subagent: true`, `mainAgent: false`, **omit write/edit tools** so reviewers stay strictly read-only.
- **UI/UX and End User Testing:** delegate visual checks, screenshots, and user-flow verification to the built-in `browser` subagent; use the built-in `image-generator` subagent for visual asset drafts if needed.
- Record each role's name and `.agents/agents/<role>.md` path in the **Team** roster in `project.md` (runtime subagent IDs are dynamic per invocation).

## Executing tickets & review loops
- **Hub-and-spoke (default):** the Lead invokes workers via `invoke_subagent` and routes finished deliverables to QA/specialty reviewers. Use `send_message` to wake idle subagents for follow-up fixes and re-review.
- **Parallel board:** for broad work split cleanly across files or packages, `/swarm` lets named workers and a verifier coordinate directly on a shared message board.
- **Context passing:** local subagents can read workspace files and attach `skills`/`rules` in frontmatter, but still include ticket-specific test commands, preferences, and acceptance criteria in the delegation prompt (never secrets), especially when running in isolated or remote sessions.

## Trackers, automation, and guardrails
- **Trackers:** GitHub Issues works with the built-in GitHub plugin (`gh` CLI). Linear, Jira, and Notion connect via MCP servers (`mcp_config.json`) or installed plugins.
- **Triggers:** Antigravity does not natively subscribe to issue-tracker webhooks. Use `/automation` or `/schedule` for recurring intake checks or daily auto-merge summaries, or drive runs from CI / the Antigravity Python SDK.
- **Guardrails:** use `hooks.json` (`PreToolUse`, `PostToolUse`, `Stop`) to deterministically enforce rules such as blocking direct pushes to base branches, scanning for secrets, or checking tests before stopping.
- **Plugin bundle (included in this repo):** `plugin.json`, `skills/factory-setup/`, starter `agents/` (`lead.md`, `dev.md`, `qa.md`), and `hooks.json` (`scripts/block-base-push.sh`) let you install the factory directly in Antigravity with no marketplace publishing: `agy plugin install https://github.com/TheCalebThornton/software-factory` (or `agy plugin install ./path/to/software-factory`).
