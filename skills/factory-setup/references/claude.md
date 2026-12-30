# Claude setup

Use this guide when running `factory-setup` in **Claude** (Claude Code or Claude Desktop).

## Where things live
- **Skill location:** `.claude/skills/factory-setup/` (workspace) or `~/.claude/skills/factory-setup/` (global).
- **Persistent workspace rules:** `CLAUDE.md` at the repository root (link to or summarize key conventions and test commands from `preferences.md`, without secrets).
- **Custom subagents (Claude Code):** `.claude/agents/<role>.md` (workspace) or `~/.claude/agents/<role>.md` (global).
- **Factory home:** the person's fork or private copy of this repository. Keep project folders (`projects/<project-slug>/`) there, not in product repositories.

## Setting up the team (step 4.5)
1. **Claude Code:** create one Markdown subagent file per approved role under `.claude/agents/<role>.md` (or `~/.claude/agents/<role>.md`) with YAML frontmatter:
   - `name`: lowercase role slug (for example, `lead`, `dev`, `qa`, `security-auditor`).
   - `description`: when to delegate to this role.
   - `tools`: explicit tool allowlist to enforce boundaries (omit edit/write tools for `lead`, `qa`, `architect`, and audit/review roles).
   - `model`: optional model override.
   - Body: the rendered role template with `{{project_name}}`, `{{project_folder}}`, and `{{playbooks_folder}}` replaced and any customizations applied.
2. **Claude Desktop:** if subagent files aren't available, create a separate Project (or saved prompt/custom instruction) per role using the rendered template and point it to the factory home files or attached docs.
3. Record each role's name and file path (or Project name) in the **Team** roster in `project.md`.

## Executing tickets
- Run **one isolated subagent or git worktree per ticket** for Dev and builder roles so concurrent tickets don't collide.
- If a worker runs in a remote or isolated session that cannot read the factory home folder, include the relevant project preferences, test commands, and environment details in its prompt (never secrets).
- Keep author and reviewer separation by invoking QA and specialty reviewers as separate read-only subagents that never edited the pull request.

## Trackers, automation, and guardrails
- **Trackers:** use `gh` CLI for GitHub Issues, or configure MCP servers for Linear, Jira, or Notion.
- **Triggers:** no built-in issue-tracker webhook routines; trigger Lead intake manually, on a schedule, or from CI/GitHub Actions.
- **Guardrails:** use Claude Code hooks (`PreToolUse`, `PostToolUse`, `Stop`) to deterministically enforce rules such as blocking pushes to base branches or running checks before finishing, in addition to repository branch protection.
