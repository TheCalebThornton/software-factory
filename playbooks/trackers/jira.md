# Jira

## Connector and keys
- Check that the Jira connector exists and can read the project's issues. If it's missing or lacks access, tell the person through the Lead, or during setup directly.
- Record the Jira project key from `projects/<project-slug>/project.md`, for example `ABC`. Issues use `ABC-123`. Work only in that project.

## Access
- **Create and assign** – after the person approves the plan, the Lead creates and assigns issues.
- **Read only** – the Lead reads issues and suggests tickets, owners, labels, and updates. The person makes the changes.
- In either mode, bots work only on assigned tickets. When writes are allowed, record progress and link proof on the issue. If permissions prevent writes, send the update to the Lead.

## Ticket fields
- **Project** and **issue type**: use the project's types, such as Story, Task, or Bug, and fill any required fields.
- **Summary** and **description**: the goal, acceptance criteria, expected proof, and required reviewers.
- **Labels**, **priority**, **parent** if applicable, and **issue links** for blockers and dependencies.
- **Assignee**: a Jira user if one fits the team's setup. Also record the owner bot in the description, since bots may not be Jira users.

## Statuses and triggers
Jira workflows vary by project. Use the available transitions to reach the closest existing status.

| Factory station | Jira category | Example status |
|---|---|---|
| Intake | To Do | Backlog or To Do |
| Plan – approved and ready | To Do | Ready or To Do |
| Build | In Progress | In Progress |
| Verify | In Progress | In Review |
| Verify – End User Testing | In Progress | In Review, or UAT if one exists |
| Release – merged and accepted | Done | Done |
| Canceled | Done | Canceled, or the project's equivalent |

Routines trigger on issue creation or status changes. If a transition isn't available, record the station in a comment when allowed. Don't mark a ticket Done while required End User Testing is still pending.

## Labels

| Purpose | Label |
|---|---|
| Bug fix | `bug` |
| Tech debt | `tech-debt` |
| Low-risk change | `risk-low` |
| Standard change | `risk-standard` |

Use existing equivalent labels or issue types if the team already has them, and record the mapping in `projects/<project-slug>/project.md`. The Lead records the risk tier and its reason on the ticket and pull request. Follow the **Merge policy** in `projects/<project-slug>/project.md`; a label alone doesn't make a change Low risk.

Jira labels can't contain spaces. Use the Bug issue type instead of, or in addition to, the `bug` label.

## Linking pull requests
- Put the uppercase issue key, such as `ABC-123`, in the branch name, commits, and pull request title or description. Add the issue link to the pull request, and add the pull request link to the issue as a comment or web link when writes are allowed.
- If a code host integration is configured, check whether it changes issue status on merge. Keep the status consistent with the remaining verification.

## Native delegation (optional, platform-specific)
- On **Grok Build / Grokbot**, an admin must connect Jira first; once connected, delegate by assigning the issue to Grok Build or mentioning it in a comment when the approved plan calls for it.
- On other platforms (Codex, Claude, Antigravity), read the ticket via MCP or CLI and launch one isolated implementation agent per ticket.
- Launch only one agent per ticket. Delegated work still needs proof and the review loop in [handoffs](../handoffs.md).
