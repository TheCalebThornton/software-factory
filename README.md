# Software Factory

A general, version-controlled template for a Grok Bot + Grok Build software factory. It isn't tied to any project. Copy it into a new repo, or clone it onto any machine (a work laptop or a personal computer), run the setup skill, review the factory it proposes, and you get a factory specialized for that project.

## How it works

The factory is a line of stations. Each one checks its own output, and any station can stop the line.

1. **Intake** – Work enters as tickets in the project's tracker (Linear, Jira, Notion, GitHub Issues, or another). Routines fire on tracker events (ticket created, status changed) instead of timers, so the factory never pays for idle checks.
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

The skill:
1. Finds the factory's templates and playbooks.
2. Analyzes the workspace or repository, read-only, to infer the product, stack, team size, tracker, environments, pipeline, and protected paths. If the workspace is empty or new, it asks for a short description and infers the rest from that.
3. Presents one proposal for the whole factory, with evidence: project basics, tracker, core team, number of Devs, specialty bots, the Lead's board access, merge policy, and environments. You can add any role you want.
4. Asks you to confirm or change anything at once. It asks only about details it couldn't infer, such as the tracker key or UAT URL.
5. After you confirm, writes `projects/<project>.md`, including **Environments and pipeline** and **Merge policy**, and creates the bots. Bots read the environments section to know where to build, test, and deploy.

Auto-merge is off by default. The maintainer can opt in and customize the [merge policy](playbooks/merge-policy.md). Role templates are offered for review: ask to see or tweak any of them, and the skill shows a draft scope for any role without a template. Nothing is created until you confirm the proposal. The skill records secret names and storage locations, never secret values.

## Repo layout

    README.md
    bots/
      _core/
        dev.md
        lead.md
        qa.md
      _specialty/
        architect.md
        art.md
        compliance.md
        devops-infra.md
        docs-auditor.md
        end-user-testing.md
        game-designer.md
        music.md
        observability.md
        performance.md
        pii-data-handling.md
        security-auditor.md
        sound.md
        ui-ux.md
    skills/
      factory-setup/SKILL.md
    playbooks/
      handoffs.md
      merge-policy.md
      proof.md
      trackers/
        github-issues.md
        jira.md
        linear.md
        notion.md
        other.md
    projects/
      _template.md

After confirmation, setup creates `projects/<project>.md` and `bots/<bot-name>/ROLE.md` for each bot. For another tracker, it also creates a filled copy of `playbooks/trackers/other.md`. You can add shared skills for specific roles under `skills/`.

## Playbooks

Three playbooks apply to every project: [handoffs](playbooks/handoffs.md), [proof](playbooks/proof.md), and [merge policy](playbooks/merge-policy.md). The merge settings in the project file still take precedence over the default merge rules.

Tracker playbooks are specific to each project. Setup links only the chosen tracker's playbook in the project file: usually one, occasionally two, for example GitHub Issues for bugs and Linear for planning. Bots read only the tracker playbooks linked there.

## Trackers

The factory is tracker-agnostic, with playbooks for Linear, Jira, Notion, GitHub Issues, and a fill-in template for any other tracker. Each project names its tracker in its project file, and bots use that tracker's connector. Bot profiles and skills say "ticket" and "tracker", never a specific product.

| Tracker | Used for | Notes |
|---|---|---|
| [Linear](playbooks/trackers/linear.md) | Any project | Native Grok Build delegation and triage rules |
| [Jira](playbooks/trackers/jira.md) | Any project | Native Grok Build delegation via assignee or @mention; needs a Grok Build admin to connect it |
| [Notion](playbooks/trackers/notion.md) | Any project | A Notion database used as the board, shared with the Notion connector. No native Grok Build delegation; the Lead hands work to the Devs. |
| [GitHub Issues](playbooks/trackers/github-issues.md) | Any project on GitHub | Issues as tickets, with an optional GitHub Project board; uses the GitHub connector or `gh` |
| [Other](playbooks/trackers/other.md) | As needed | Works if a connector exists |

## Handoff format

Every handoff uses the same sections, in the same order. See [handoffs](playbooks/handoffs.md) for examples, return reports, and reviewer verdicts, and [proof](playbooks/proof.md) for the evidence each kind of work needs.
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
