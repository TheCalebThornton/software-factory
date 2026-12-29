# Software Factory

A general, version-controlled template for a Grok Bot + Grok Build software factory. It isn't tied to any project. Copy it into a new repo, or clone it onto any machine (a work laptop or a personal computer), run the setup skill, answer a few questions, and you get a factory specialized for that project.

## How it works

The factory is a line of stations. Each one checks its own output, and any station can stop the line.

1. **Intake** – Work enters as tickets in the project's tracker (Linear, Jira, or another). Routines fire on tracker events (ticket created, status changed) instead of timers, so the factory never pays for idle checks.
2. **Plan** – The **Lead** is the only bot the human talks to. It turns ideas into a proposed plan of tickets and owners, and never writes code itself.
3. **Build** – The **Dev** bot, plus any specialty bots, launch Grok Build cloud agents, one VM per ticket, with a detailed prompt and the proof they expect back.
4. **Verify** – The **QA** bot, which never saw the code being written, does Dev QA on the pull request: it checks the attached proof, runs tests, reviews CI results, and tries to break the preview or local build. If the project has an **End User Testing** bot, that bot then tests real user workflows after the change deploys to UAT or staging. Both bots use the environments recorded in the project file. The Lead names the required reviewers for each ticket. The Dev waits for all of them, addresses every comment on the same pull request, and asks for re-review, repeating until all required reviews pass. A loop stuck on the same issue for three rounds goes to the Lead.
5. **Release** – After verification passes, including End User Testing if the project has that bot, the human approves release to production. For merging, the Lead classifies each pull request as Low risk or Standard using the project's merge policy. By default, a person approves every merge. If the maintainer opts in, Low-risk changes can be auto-merged as the project file defines; see [the merge policy](playbooks/merge-policy.md). Standard changes need the person's approval.

## The team

**Core team** – every project gets these three:

| Bot | Owns |
|---|---|
| Lead | Planning, routing, and talking to the human. Never writes code. |
| Dev | Implementing tickets through cloud agents and opening pull requests with proof. |
| QA | Dev QA on pull requests: testing and reviewing work it didn't write. |

Default templates for both core and specialty bots are in `bots/_core/` and `bots/_specialty/`. A second or additional Dev uses `bots/_core/dev.md`.

**Specialty bots** – chosen per project during setup. The list is open-ended, and the setup skill suggests roles that fit. For example:
| If the project... | Suggest |
|---|---|
| Is fintech, SaaS, or handles money or customer data | [Security Auditor](bots/_specialty/security-auditor.md), [PII and Data Handling](bots/_specialty/pii-data-handling.md), [Performance](bots/_specialty/performance.md), [Compliance](bots/_specialty/compliance.md) |
| Has a user-facing UI | [UI/UX](bots/_specialty/ui-ux.md) |
| Is a game | [Game Designer](bots/_specialty/game-designer.md), [Art](bots/_specialty/art.md), [Sound](bots/_specialty/sound.md), [Music](bots/_specialty/music.md) |
| Has a deployed environment where end users matter | [End User Testing](bots/_specialty/end-user-testing.md) |
| Runs services in production | [DevOps/Infra](bots/_specialty/devops-infra.md), [Observability](bots/_specialty/observability.md) |
| Has heavy docs or an audit trail | [Auditor/Docs](bots/_specialty/docs-auditor.md) |
| Has big features that cut across several systems | [Architect](bots/_specialty/architect.md) |
| Has a large or parallel backlog | [A second Dev](bots/_core/dev.md) |

Roles can be skipped when they don't fit; for example, a client-side offline game probably doesn't need Security Auditor.

## Working with the Lead

Talk to the Lead in plain language and ramble ideas. It asks only the questions it needs, then proposes a plan: the tickets, which bot owns each, and the order. Nothing happens until you approve or tweak that plan. You can also hand it an exact ticket and owner directly.

What the Lead may do on the board is set per project:
- **Create and assign** – after you approve its plan, it creates stories and assigns them.
- **Read only** – it reads the board and suggests tickets, and you create them.

## Installing the setup skill

The `factory-setup` skill follows the standard Agent Skills layout (`skills/<name>/SKILL.md`), so any tool that reads that format can install it.

**Grok Bot**
1. Clone this repo, or your copy of it, onto the machine your bot works from.
2. Ask any bot to save `skills/factory-setup/SKILL.md` as a skill. Every one of your bots can use it after that.
3. Ask a bot to run the `factory-setup` skill.

**Claude Code, Cursor, Codex, GitHub Copilot, and other agents**

Install it with the open `skills` CLI (requires Node.js):

```bash
npx skills add TheCalebThornton/software-factory --skill factory-setup
```

Add `-g` to install it for all your projects, or `--agent <name>` to target one agent. Use your own fork's `owner/repo` if you copied the template. This installs only the skill's folder. The skill reads the role templates and playbooks from the full repo, so if they're missing it offers to clone the template or read them from GitHub.

**Manual install**

Copy the `skills/factory-setup/` folder into your agent's skills folder, such as `.claude/skills/`, `.cursor/skills/`, or `.agents/skills/`.

## Getting started

1. Copy this template into a new repo, or clone it onto the machine you'll work from.
2. Point your Grok Bot at the checkout and run the `factory-setup` skill.

The skill asks:
1. Project name, repository, and base branch.
2. Gaps in the discovered environments and pipeline.
3. Which ticket tracker (Linear, Jira, or other) and the team or project key.
4. Whether the Lead can create stories or only read the board.
5. Which specialty bots you want. You can name any role, and it suggests some that fit.
6. Whether to allow auto-merge for low-risk changes. It is off by default. The skill shows default merge rules and the protected paths it found, and the maintainer can accept, change, or drop any of those defaults.

After project basics, the skill scans the project's code repository for CI workflows, the branch and pull request flow, deployments, environments, cloud services, and test commands. It shows each finding with its source file and asks only about missing or conflicting details. It records secret names and storage locations, never secret values.

For each core and specialty bot, the skill shows a short summary of the default role template, if one exists, and asks whether it looks right or needs changes. Templates are offered for review, never auto-applied. For a role without a template, the skill drafts a scope for review.

It then writes `projects/<project>.md`, including **Environments and pipeline** and **Merge policy**, and creates the bots. Bots read that section to know where to build, test, and deploy.

## Repo layout

    bots/
      _core/<role>.md                        # role templates: lead, dev, qa
      _specialty/<role>.md                   # reusable specialty templates (see the suggestion table above)
      <bot-name>/ROLE.md                     # project-specific bots written during setup
    skills/
      factory-setup/SKILL.md                 # new-project setup
      <skill>/SKILL.md                       # shared skills for each role
    playbooks/
      handoffs.md                            # fixed handoff format between bots
      proof.md                               # what counts as proof for each kind of change
      merge-policy.md                        # default risk tiers and merge rules; project settings take precedence
      trackers/<tracker>.md                  # status names, PR linking, trigger events
    projects/
      _template.md
      <project>.md                           # tracker, key, Lead access, environments, pipeline, merge policy, team, domain rules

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
- Required reviewers (always QA, plus the specialty bots the change touches)
- Owner bot

## Rules

- One bot, one job, with written limits on what it won't do.
- Only the Lead talks to the human.
- The bot that writes the code never reviews it.
- Every pull request carries proof.
- Merges follow the **Merge policy** in the project file. Standard changes need the person's approval; Low-risk changes are auto-merged only if the maintainer opted in. Never auto-merge if CI is failing or the Lead is unsure.
- Production deploys need human approval unless the project says otherwise.
- Secrets, connector logins, and bot memory are never committed.

## Syncing

The repo is the source of truth. Changes to bots, skills, or routines get committed here. A sync routine exports the live setup to a branch so any drift shows up as a diff.
