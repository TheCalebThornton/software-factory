# Notion

## Connector and database
- Check that the Notion connector exists and that the database used as the board is shared with it. Confirm by reading the database's properties and a page from it.
- If the connector is missing or can't see the database, tell the person through the Lead, or during setup directly. The person connects Notion or shares the database with the connection.
- Record the database name, URL, and ID or link in `projects/<project-slug>/project.md`. Notion databases don't have team keys by default. Use an existing Notion unique ID property, or use the page URL as the ticket link and record a project prefix if one is needed.
- Work only in the recorded database. Map any existing properties with different names rather than renaming them.

## Access
- **Create and assign** – after the person approves the plan, the Lead creates a page in the database for each ticket and sets its owner.
- **Read only** – the Lead reads the database and suggests tickets, owners, properties, and updates. The person makes the changes.
- Create the database or add missing properties only after the person approves. In read-only mode, the person makes those changes.
- Bots work only on assigned tickets. When writes are allowed, record progress and link proof in a comment or in the page body. If permissions prevent writes, send the update to the Lead.

## Database properties

| Property | Notion type | Contents |
|---|---|---|
| Name | Title | Ticket title |
| ID | Unique ID | Ticket identifier, if the database has one |
| Status | Status or Select | Current factory station, using the mapping below |
| Owner | Text | Owner bot name; use a separate Person property if a human owner is also needed |
| Risk tier | Select | `risk-low` or `risk-standard`, set by the Lead |
| Type | Select | `bug`, `tech-debt`, or `feature` |
| Goal | Text or page body | The intended outcome |
| Acceptance criteria | Text | Checklist of conditions the work must meet |
| Blockers | Relation or Text | Blocking tickets or reasons |
| Expected proof | Text | Evidence the owner must attach |
| Required reviewers | Multi-select | QA and any specialty reviewers |
| PR link | URL | Pull request URL |

Use existing equivalent properties or options if the database already has them, and record the mapping in `projects/<project-slug>/project.md`. The Lead records the reason for the risk tier on the page and pull request. Follow the **Merge policy** in `projects/<project-slug>/project.md`; a risk value alone doesn't make a change Low risk.

## Statuses and triggers

| Factory station | Notion status |
|---|---|
| Intake | Backlog |
| Plan – approved and ready | Ready |
| Build | In Progress |
| Verify | In Review |
| Verify – End User Testing | UAT |
| Release – merged and accepted | Done |
| Canceled | Canceled |

Map these to the database's existing options. Use the connector's events for page creation or status changes if it provides them. If it doesn't, agree with the person on how to notify the factory; don't assume events are available. Don't mark a ticket Done while required End User Testing is still pending.

## Linking pull requests
- Put the ticket ID, or the project prefix and identifier, in the branch name, commits, and pull request title. Add the Notion page URL to the pull request description.
- Add the pull request URL to the page's **PR link** property when writes are allowed. Put proof links in the page body or a comment.

## Handoff to Devs
- Notion has no built-in agent delegation.
- The Lead hands approved tickets to the Devs using [handoffs](../handoffs.md). The Dev launches one isolated implementation agent per ticket and follows the normal review loop.
