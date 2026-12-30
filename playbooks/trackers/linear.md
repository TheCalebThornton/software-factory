# Linear

## Connector and keys
- Check that the Linear connector exists and can read the team's issues. If it's missing or lacks access, tell the person through the Lead, or during setup directly.
- Use the team key recorded in `projects/<project-slug>/project.md`, for example `ABC`. Issues use `ABC-123`. Work only in that team and, if one is recorded, the relevant Linear project.

## Access
- **Create and assign** – after the person approves the plan, the Lead creates and assigns issues.
- **Read only** – the Lead reads issues and suggests tickets, owners, labels, and updates. The person makes the changes.
- In either mode, bots work only on assigned tickets. When writes are allowed, record progress and link proof on the issue. If permissions prevent writes, send the update to the Lead.

## Ticket fields
- **Team**, and **project** if applicable.
- **Title** and **description**: the goal, acceptance criteria, expected proof, and required reviewers.
- **Labels**, **priority**, and **relations** for blockers and dependencies.
- **Assignee**: a Linear user if one fits the team's setup. Also record the owner bot in the description, since bots may not be Linear users.

## Statuses and triggers
Check the team's actual workflow states and use the closest match.

| Factory station | Linear status |
|---|---|
| Intake | Triage or Backlog |
| Plan – approved and ready | Todo |
| Build | In Progress |
| Verify | In Review, or the team's existing review status |
| Verify – End User Testing | In Review, or a separate UAT status if one exists |
| Release – merged and accepted | Done |
| Canceled | Canceled |

Routines trigger on issue creation or status changes. If a status change isn't available, record the station in a comment when allowed. Don't mark a ticket Done while required End User Testing is still pending.

## Labels

| Purpose | Label |
|---|---|
| Bug fix | `bug` |
| Tech debt | `tech-debt` |
| Low-risk change | `risk-low` |
| Standard change | `risk-standard` |

Use existing equivalent labels or issue types if the team already has them, and record the mapping in `projects/<project-slug>/project.md`. The Lead records the risk tier and its reason on the ticket and pull request. Follow the **Merge policy** in `projects/<project-slug>/project.md`; a label alone doesn't make a change Low risk.

## Linking pull requests
- Put the issue ID in the branch name, commits, and pull request title or description, and add the issue link to the pull request. Add the pull request link to the issue when writes are allowed.
- Linear can link issues automatically when its code host integration is configured. Check whether that integration changes the issue status on merge, and keep the status consistent with the remaining verification.

## Native delegation (optional, platform-specific)
- On **Grok Build / Grokbot**, Linear supports native delegation and triage rules. Use them if available and the approved plan calls for delegation. On other platforms (Codex, Claude, Antigravity), read the ticket via MCP or CLI and launch one isolated implementation agent per ticket.
- Launch only one agent per ticket; don't also start the same work another way. Delegated work still needs proof and the review loop in [handoffs](../handoffs.md).