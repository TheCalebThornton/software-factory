# Other tracker: <tracker name>

Copy this file to `projects/<project-slug>/tracker-<tracker-name>.md` and fill it in during setup. Leave this original template unchanged. Record only connector names, never credentials.

## Connector and keys
- **Tracker name:**
- **Connector name and check:** (confirm it can read tickets in the chosen board or project)
- **Team, project, or board key and ticket ID format:**

## Access
- **Create and assign** – after the person approves the plan, the Lead creates and assigns tickets.
- **Read only** – the Lead reads tickets and suggests tickets, owners, labels, and updates. The person makes the changes.
- **How other bots record progress and proof:**

## Ticket fields

| Information | Tracker field |
|---|---|
| Title | |
| Goal and acceptance criteria | |
| Owner bot | |
| Blockers and dependencies | |
| Expected proof | |
| Required reviewers | |
| Priority and type | |

## Statuses and triggers

| Factory station | Tracker status |
|---|---|
| Intake | |
| Plan – approved and ready | |
| Build | |
| Verify | |
| Verify – End User Testing | |
| Release – merged and accepted | |
| Canceled | |

- **Trigger events for routines:** (ticket created, status changed)
- **Fallback if the connector has no events:** (agree with the person)

## Labels

| Purpose | Label or ticket type |
|---|---|
| Bug fix | |
| Tech debt | |
| Low-risk change | |
| Standard change | |

The Lead records the risk tier and its reason on the ticket and pull request. Follow the **Merge policy** in `projects/<project-slug>/project.md`.

## Linking pull requests
- **Where to put the ticket ID in branches, commits, or pull requests:**
- **How to add the pull request link to the ticket:**
- **Automatic status changes on merge, if any:**

## Native delegation (optional, platform-specific)
- **Available?** (yes or no; if available, describe how to use it and any admin requirements)
- If unavailable, bots read the ticket through the connector/MCP/CLI and launch one isolated implementation agent per ticket. All work needs proof and the review loop in the shared `handoffs.md` playbook.
