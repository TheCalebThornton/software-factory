# Software Factory

A general, version-controlled template for a Grok Bot + Grok Build software factory. It isn't tied to any project. Copy it into a new repo, or clone it onto any machine (a work laptop or a personal computer), run the setup skill, answer a few questions, and you get a factory specialized for that project.

## How it works

The factory is a line of stations. Each one checks its own output, and any station can stop the line.

1. **Intake** – Work enters as tickets in the project's tracker (Linear, Jira, or another). Routines fire on tracker events (ticket created, status changed) instead of timers, so the factory never pays for idle checks.
2. **Plan** – The **Lead** is the only bot the human talks to. It turns ideas into a proposed plan of tickets and owners, and never writes code itself.
3. **Build** – The **Dev** bot, plus any specialty bots, launch Grok Build cloud agents, one VM per ticket, with a detailed prompt and the proof they expect back.
4. **Verify** – The **QA** bot, which never saw the code being written, tries to break each pull request and checks the attached proof (tests, recordings).
5. **Release** – The human approves merges. Low-risk changes can later be allowed to merge automatically once the pipeline has earned trust.

## The team

**Core team** – every project gets these three:

| Bot | Owns |
|---|---|
| Lead | Planning, routing, and talking to the human. Never writes code. |
| Dev | Implementing tickets through cloud agents and opening pull requests with proof. |
| QA | Testing and reviewing work it didn't write. |

**Specialty bots** – chosen per project during setup. The list is open-ended, and the setup skill suggests roles that fit. For example:
- A fintech or financial app probably wants a **Security Auditor**, a **PII and Data Handling** bot, a **Performance** bot, and a **Compliance** bot.
- A client-side offline game probably skips Security and adds **Game Designer**, **Art**, **Sound**, and **Music**.

## Working with the Lead

Talk to the Lead in plain language and ramble ideas. It asks only the questions it needs, then proposes a plan: the tickets, which bot owns each, and the order. Nothing happens until you approve or tweak that plan. You can also hand it an exact ticket and owner directly.

What the Lead may do on the board is set per project:
- **Create and assign** – after you approve its plan, it creates stories and assigns them.
- **Read only** – it reads the board and suggests tickets, and you create them.

## Getting started

1. Copy this template into a new repo, or clone it onto the machine you'll work from.
2. Point your Grok Bot at the checkout and run the `factory-setup` skill.

The skill asks:
1. Project name, repository, and base branch.
2. Which ticket tracker (Linear, Jira, or other) and the team or project key.
3. Whether the Lead can create stories or only read the board.
4. Which specialty bots you want. You can name any role, and it suggests some that fit.

It then writes `projects/<project>.md` and creates the bots.

## Repo layout

    bots/
      _core/lead/  _core/dev/  _core/qa/     # role templates for the core team
      _specialty/<role>/                     # reusable specialty templates (security, ui, art...)
    skills/
      factory-setup/SKILL.md                 # new-project setup
      <skill>/SKILL.md                       # shared skills for each role
    playbooks/
      handoffs.md                            # fixed handoff format between bots
      proof.md                               # what counts as proof for each kind of change
      trackers/<tracker>.md                  # status names, PR linking, trigger events
    projects/
      _template.md
      <project>.md                           # tracker, key, Lead access, team, domain rules

## Trackers

The factory is tracker-agnostic. Each project names its tracker in its project file, and bots use that tracker's connector. Bot profiles and skills say "ticket" and "tracker", never a specific product.

| Tracker | Used for | Notes |
|---|---|---|
| Linear | Any project | Native Grok Build delegation and triage rules |
| Jira | Any project | Native Grok Build delegation via assignee or @mention; needs a Grok Build admin to connect it |
| Other | As needed | Works if a connector exists |

## Handoff format

Every handoff uses the same sections, in the same order:
- Ticket (tracker ID and link)
- Goal and acceptance criteria
- Blockers and dependencies
- Expected proof
- Owner bot

## Rules

- One bot, one job, with written limits on what it won't do.
- Only the Lead talks to the human.
- The bot that writes the code never reviews it.
- Every pull request carries proof.
- Secrets, connector logins, and bot memory are never committed.

## Syncing

The repo is the source of truth. Changes to bots, skills, or routines get committed here. A sync routine exports the live setup to a branch so any drift shows up as a diff.
