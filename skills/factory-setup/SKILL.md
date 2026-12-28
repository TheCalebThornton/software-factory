---
name: factory-setup
description: Use when standing up the software factory for a new project. Asks which tracker, what the Lead may do on the board, and which specialty bots the project needs, then writes projects/<project>.md and creates the bots.
---

# Factory setup

Run this once per new project, from a fresh copy or checkout of the template. Ask the questions in order, one at a time. Don't create anything until the person confirms the summary at the end.

## 1. Project basics
- Project name and short description (what it is, who uses it).
- Repository and base branch.

## 2. Ticket tracker
Ask: "Which ticket tracker does this project use?"
- Linear
- Jira
- Other (ask which one, and check that a connector exists for it)

Then ask for the team or project key, for example `CAL` in Linear or `ABC` in Jira.

## 3. Lead's board access
Ask: "What can the Lead do on the board?"
- **Create and assign** – the Lead proposes a plan, and after approval it creates stories and assigns them.
- **Read only** – the Lead reads the board and suggests tickets, and the person creates them.

## 4. Core team (always created)
- **Lead** – the only bot the person talks to. Plans, routes, and never writes code.
- **Dev** – implements tickets through cloud agents and opens pull requests with proof.
- **QA** – tests and reviews work it didn't write, and tries to break it.

## 5. Specialty bots (open-ended)
Ask: "What specialty bots does this project need?" The person may name any role. Suggest roles that fit the project, based on its description:

| If the project... | Suggest |
|---|---|
| Is fintech or handles money or customer data | Security Auditor, PII and Data Handling, Performance, Compliance |
| Has a user-facing UI | UI/UX |
| Is a game | Game Designer, Art, Sound, Music |
| Runs services in production | DevOps/Infra, Observability |
| Has heavy docs or an audit trail | Auditor/Docs |
| Has a large or parallel backlog | A second Dev |

Suggest only the roles that fit. For example, a fintech app needs a Security Auditor, PII and Data Handling, Performance, and Compliance, while a client-side offline game needs none of those.

For each specialty bot, ask for one line: what it owns and what it must not touch.

## 6. Confirm and create
Read back a summary of the tracker, the key, the Lead's access, the core team, and the specialty bots. After a yes:
1. Write `projects/<project>.md` from `projects/_template.md`.
2. Create a `bots/<bot-name>/` folder for each bot, from the role templates.
3. Create the bots and point them at the project file.
