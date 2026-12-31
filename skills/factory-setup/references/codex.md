# OpenAI Codex setup

Use this guide when running `factory-setup` in **OpenAI Codex** (CLI, desktop app, or cloud).

## Where things live
- **Skill location:** `.agents/skills/factory-setup/` (workspace) or `~/.codex/skills/factory-setup/` (global).
- **Persistent workspace rules:** `AGENTS.md` at the repository root (keep concise; link to `project.md` and `preferences.md` or summarize key conventions and test commands).
- **Factory home:** the person's fork or private copy of this repository. Keep project folders (`projects/<project-slug>/`) there, not in product repositories.

## Setting up the team (step 4.5)
Codex does not have persistent Grok Build-style bot profiles with static bot IDs or webhook routines. Instead:
1. Render each approved role template (replacing `{{project_name}}`, `{{project_folder}}`, and `{{playbooks_folder}}`) with any agreed customizations from `preferences.md`.
2. Save the rendered role prompts in the factory home or reference them directly when launching Codex tasks. In the **Team** roster in `project.md`, record the role name and how it is invoked (for example, `local task`, `cloud task`, or custom prompt path) in place of a bot ID.
3. For a role without a template, create a self-contained prompt using the agreed scope plus the shared handoff, core rules, and project files sections.

## Executing tickets

Use the [Codex dispatch playbook](../../../playbooks/codex-dispatch.md) to keep one Lead chat responsible for collecting worker results, routing reviews and fixes, and reporting progress through the project merge gate. Apply it when rendering the Lead, Dev, and QA prompts, and include the relevant instructions when a worker cannot read the factory home.

- Run **one isolated Codex task (or git worktree) per ticket** for implementation roles (Dev and builder specialties).
- Isolated cloud tasks may not have access to the local factory home folder. Include the relevant project preferences, test commands, and environment details directly in the task prompt (never secrets).
- Keep author and reviewer separation by running **QA and specialty reviewers in a separate task** that did not write the code, instructed to review read-only and post a structured verdict.

## Trackers, automation, and guardrails
- **Trackers:** use `gh` CLI for GitHub Issues, or configure the matching MCP server / connector for Linear, Jira, or Notion.
- **Triggers:** there are no built-in webhook routines from issue trackers. Trigger Lead intake and daily auto-merge summaries manually, on a schedule, or from CI/GitHub Actions.
- **Guardrails:** because rules in `AGENTS.md` and role prompts are instruction-level, back up critical rules (no direct pushes to base branches, required checks, protected paths) with repository branch protection, CODEOWNERS, and CI.

## Refresh an existing factory

For an existing project, reload the project files and dispatch playbook in the Lead chat and use [Refresh bot descriptions from templates](../SKILL.md#refresh-bot-descriptions-from-templates) for any affected roles. Continue from the current tracker and PR records.
