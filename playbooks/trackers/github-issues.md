# GitHub Issues

## Connector and keys
- Check that the GitHub connector, or the authenticated `gh` CLI, can read the repository and that issues are enabled there. If the project uses a GitHub Project board, check access to that board separately.
- If access is missing, tell the person through the Lead, or during setup directly. Never record credentials.
- Record the repository as `owner/repo` in place of a tracker key. Each issue is a ticket, identified by its number, such as `#42`. Work only in that repository. Record the GitHub Project board's URL if the project uses one.

## Access
- **Create and assign** – after the person approves the plan, the Lead creates issues, sets labels, and records the owner bot.
- **Read only** – the Lead reads issues and the board, and suggests tickets, owners, labels, and updates. The person makes the changes.
- Create missing labels, issue templates, or board fields only after the person approves. Bots work only on assigned tickets. When writes are allowed, record progress and link proof in issue comments; otherwise, send the update to the Lead.

## Ticket fields
- **Title** and **body**: the goal, acceptance criteria, blockers and dependencies, expected proof, and required reviewers.
- **Owner bot**: bots can't be GitHub assignees. Record the owner bot in a label, such as `owner:dev`, or in a GitHub Project custom field, such as **Owner bot**.
- **Assignee**: optional, and only for a human collaborator who should oversee the issue. Assigning a person doesn't change which bot owns the work.
- **Milestone**, sub-issues, or linked issues: use these for grouping and dependencies if the repository supports them.

## Issue templates
Use the repository's existing issue templates in `.github/ISSUE_TEMPLATE/`. If there are none, the Lead may propose a template for the person to approve, for example `.github/ISSUE_TEMPLATE/ticket.yml`:

```yaml
name: Ticket
description: A unit of work for the factory
body:
  - type: textarea
    id: goal
    attributes:
      label: Goal
    validations:
      required: true
  - type: textarea
    id: acceptance-criteria
    attributes:
      label: Acceptance criteria
      value: "- [ ] "
    validations:
      required: true
  - type: dropdown
    id: type
    attributes:
      label: Type
      options: [bug, tech-debt, feature]
  - type: textarea
    id: blockers
    attributes:
      label: Blockers and dependencies
```

The form's dropdown records the type in the issue body; still set the matching label on the issue.

## Labels

| Purpose | Label |
|---|---|
| Bug fix | `bug` |
| Tech debt | `tech-debt` |
| Feature | `feature` |
| Low-risk change | `risk-low` |
| Standard change | `risk-standard` |
| Owner bot | `owner:<bot-name>`, unless a board field is used |

Use existing equivalent labels if the repository already has them, and record the mapping in `projects/<project-slug>/project.md`. When the owner or risk tier changes, replace the old label. The Lead records the risk tier and its reason on the issue and pull request. Follow the **Merge policy** in `projects/<project-slug>/project.md`; a label alone doesn't make a change Low risk.

## Statuses and triggers
A GitHub Project board is optional. If there is one, map its **Status** field to the factory stations. Without one, use the issue state and the fallback labels below.

| Factory station | GitHub Project status | Issue state | Fallback label without a board |
|---|---|---|---|
| Intake | Backlog | Open | `status:backlog` |
| Plan – approved and ready | Ready | Open | `status:ready` |
| Build | In Progress | Open | `status:in-progress` |
| Verify | In Review | Open | `status:in-review` |
| Verify – End User Testing | UAT | Open | `status:uat` |
| Release – merged and accepted | Done | Closed as completed | None |
| Canceled | Canceled, or Done | Closed as not planned | None |

Map these to existing board options when the names differ. Routines trigger on issue creation, label changes, or board status changes, if the connection provides those events. If it doesn't, agree with the person on how to notify the factory.

## Linking pull requests
- Put the issue number in the branch name or pull request title, and put `Fixes #42` in the pull request description. GitHub closes the issue when the pull request merges into the default branch.
- For an issue in another repository, use `Fixes owner/repo#42`.
- If the issue must stay open after merging, for example until End User Testing or another pull request is finished, use `Refs #42` instead and close it when the remaining work is done.
- Add the pull request link as a comment on the issue when writes are allowed.

## Handoff to Devs
- The Lead hands approved issues to the Devs using [handoffs](../handoffs.md). The Dev launches a Grok Build cloud agent and follows the normal review loop, with one agent per ticket.
