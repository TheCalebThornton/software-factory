# Grokbot (Grok Build) setup

Use this guide when running `factory-setup` in **Grok Build / Grokbot**.

## Where things live
- **Factory home:** a local checkout of the person's fork or private copy of this repository on disk.
- **Project folder:** `{{project_folder}}/` (absolute path, no trailing slash).
- **Playbooks folder:** `{{playbooks_folder}}/` (absolute path, no trailing slash).
- **Bots:** persistent bot profiles managed in Grok Build.

## Creating the team (step 4.5)
1. For each approved role, copy its template from `bots/_core/` or `bots/_specialty/` into the bot's own description or profile.
2. Apply any agreed customizations from `preferences.md` and replace every placeholder (`{{project_name}}`, `{{project_folder}}`, `{{playbooks_folder}}`) with real values. Use absolute paths without trailing slashes.
3. For a role without a shared template, build a self-contained description from the agreed scope plus the shared handoff, core rules, and project files sections of an existing template.
4. Record each bot's name and ID in the **Team** roster in `project.md`.

## Executing tickets
- Dev and builder roles launch **one Grok Build cloud agent per ticket** against the affected repository or repositories and open a pull request linked to the ticket.
- Cloud agents cannot see the factory home files directly. When launching one, include the relevant project preferences, test commands, and environment details in its prompt (never secrets).
- Review loops run between persistent bots via handoffs and return reports, without polling.

## Trackers, connectors, and routines
- **Connectors:** confirm the matching Grok Build connector (Linear, Jira, Notion, GitHub, or other) has access to the project board.
- **Native delegation:**
  - **Linear:** supports native Grok Build delegation and triage rules when enabled and approved in the plan.
  - **Jira:** requires a Grok Build admin to connect Jira first; delegate by assigning the issue or mentioning Grok Build.
  - **Notion / GitHub Issues:** no native delegation assumed; the Lead hands approved tickets to Dev, and Dev launches one cloud agent per ticket.
- **Routines:** configure event-driven routines on issue creation, label changes, or status changes when the connector provides those events; otherwise agree on a manual or scheduled intake cadence.
