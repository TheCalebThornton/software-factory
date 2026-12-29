---
name: factory-setup
description: Use when standing up the software factory for a new project. Asks which tracker, what the Lead may do on the board, and which specialty bots the project needs, then writes projects/<project>.md and creates the bots.
---

# Factory setup

Run this once per new project, from a fresh copy or checkout of the template. Ask the questions in order, one at a time. Don't create anything until the person confirms the summary at the end.

## 0. Find the factory files
This skill reads role templates from `bots/_core/` and `bots/_specialty/`, the project form `projects/_template.md`, and the playbooks in `playbooks/`. Look for them relative to this skill (`../../`) or in the current checkout of the template.

If they're missing, for example because only this skill's folder was installed with `npx skills add`, tell the person and offer two options:
- Clone the template, `https://github.com/TheCalebThornton/software-factory` or their own copy, and work from that checkout. This is the recommended option.
- Read the files read-only from that repository's default branch for this session.

Don't invent templates or playbooks from memory.

## 1. Project basics
- Project name and short description (what it is, who uses it).
- Repository and base branch.

## 2. Discover environments and pipeline
Scan the project's code repository from step 1 on its base branch, read-only. Use an existing checkout or read-only repository access. If the repository is new, empty, or inaccessible, mark everything unknown and ask.
- **CI config** – `.github/workflows/`, `.gitlab-ci.yml`, `Jenkinsfile`, `azure-pipelines.yml`, `.circleci/`, `bitbucket-pipelines.yml`. Record each workflow's triggers, jobs, and checks.
- **Branch and PR flow** – default branch, release branches, branch naming, which branches pull requests target and how changes are promoted between branches, CODEOWNERS, and pull request templates. Check available read-only repository settings for required checks and reviews.
- **Merge safety** – propose protected paths found in the repo, such as auth, payments, personal data, migrations, infrastructure, and CI directories. Check branch protection status through read-only repository settings, and find the default merge method. Mark anything you can't read as unknown.
- **Deploy and infrastructure** – Dockerfiles, Docker Compose, Kubernetes and Helm, Terraform, CDK, CloudFormation, Pulumi, serverless configs, Vercel, Netlify, Fly, and deploy scripts or build definitions for downloadable products.
- **Environments** – environment names in workflows and configs, such as dev, staging, UAT, and prod, plus preview environments and their URLs. Record how each one deploys.
- **Cloud providers and services** – infer from CI deployment settings, infrastructure code, SDKs, and config files. Separate explicit evidence from inferences.
- **Test commands** – build, lint, unit, integration, and end-to-end commands from package scripts, Makefiles, build files, and CI jobs.
- **Secrets** – never read or record secret values. Don't open `.env` files, private keys, or credential files, and don't dump CI or cloud secrets. Record only secret names and where they live, such as a CI secret name or a secrets manager entry. Redact any credentials in URLs or other files.

Present what you found, citing the source file for each item, and mark anything missing or conflicting as unknown. Include where Dev QA runs (a pull request preview or local build) and where End User Testing would run after deployment (UAT or staging). Ask the person only about gaps and conflicts, such as which UAT or staging environment and URL End User Testing should use, test accounts and test data, or who approves production deploys. If the project has no deployed environment, such as an offline game, record how builds are tested and delivered instead. Record any remaining unanswered items as open questions. Keep the results until the final confirmation.

## 3. Ticket tracker
Ask: "Which ticket tracker does this project use?"
- Linear
- Jira
- Other (ask which one, and check that a connector exists for it)

Then ask for the team or project key, for example `CAL` in Linear or `ABC` in Jira.

## 4. Lead's board access
Ask: "What can the Lead do on the board?"
- **Create and assign** – the Lead proposes a plan, and after approval it creates stories and assigns them.
- **Read only** – the Lead reads the board and suggests tickets, and the person creates them.

## 5. Core team (always created)
- **Lead** (`bots/_core/lead.md`) – the only bot the person talks to. Plans, routes, and never writes code.
- **Dev** (`bots/_core/dev.md`) – implements tickets through cloud agents and opens pull requests with proof.
- **QA** (`bots/_core/qa.md`) – does Dev QA on pull requests, testing and reviewing work it didn't write, and tries to break it.

For each core bot, show a short summary of its template (purpose, what it owns, what it must not touch) and ask: "Does this look right, or want changes?" Record the person's answer and any changes. Templates are only a starting point; never apply one without the person's agreement.

## 6. Specialty bots (open-ended)
Ask: "What specialty bots does this project need?" The person may name any role. Suggest roles that fit the project, based on its description:

| If the project... | Suggest |
|---|---|
| Is fintech, SaaS, or handles money or customer data | [Security Auditor](../../bots/_specialty/security-auditor.md), [PII and Data Handling](../../bots/_specialty/pii-data-handling.md), [Performance](../../bots/_specialty/performance.md), [Compliance](../../bots/_specialty/compliance.md) |
| Has a user-facing UI | [UI/UX](../../bots/_specialty/ui-ux.md) |
| Is a game | [Game Designer](../../bots/_specialty/game-designer.md), [Art](../../bots/_specialty/art.md), [Sound](../../bots/_specialty/sound.md), [Music](../../bots/_specialty/music.md) |
| Has a deployed environment where end users matter | [End User Testing](../../bots/_specialty/end-user-testing.md) |
| Runs services in production | [DevOps/Infra](../../bots/_specialty/devops-infra.md), [Observability](../../bots/_specialty/observability.md) |
| Has heavy docs or an audit trail | [Auditor/Docs](../../bots/_specialty/docs-auditor.md) |
| Has big features that cut across several systems | [Architect](../../bots/_specialty/architect.md) |
| Has a large or parallel backlog | [A second Dev](../../bots/_core/dev.md) |

Suggest only the roles that fit. For example, a fintech app needs a Security Auditor, PII and Data Handling, Performance, and Compliance, while a client-side offline game needs none of those.

For each specialty bot, use the template linked in the table or look for another matching template in `bots/_specialty/`. A second or additional Dev uses `bots/_core/dev.md`.
- If a template exists, show a short summary (purpose, what it owns, what it must not touch) and ask: "Does this look right, or want changes?" Record the answer and any changes; never apply it automatically.
- If no template exists, draft one line saying what the bot owns and what it must not touch, and ask the person to confirm or change it.

## 7. Merge policy
Ask: "Allow auto-merge for low-risk changes (bug fixes and small tech debt)?" Say that auto-merge stays off unless the maintainer opts in.

Show the defaults from `playbooks/merge-policy.md` as a starting point: bug fixes and small tech-debt changes, up to about 200 changed lines and 10 files, no new features, dependencies, or public API changes, the default protected areas, required CI checks, Dev QA with evidence, no blocking specialty findings, the Lead as merger, updates to the branch before merging, and a daily summary. Show the repository's merge method. Also show the protected paths and branch protection status found in step 2.

If the maintainer opts in, ask them to customize these defaults. They can accept, change, or drop any of them, including eligible change types (for example, adding docs or dependency patch updates), size thresholds, protected areas, required checks and reviewers, who merges, and summary cadence. Explain that auto-merge never happens if CI is failing or the Lead is unsure. If they decline or don't choose, record auto-merge as off.

Ask the maintainer to confirm the protected paths and the reported branch protection status. Record every chosen setting explicitly for **Merge policy** in the project file, including any defaults they accepted or dropped. Wait for the final confirmation before writing it.

## 8. Confirm and create
Read back a summary of the tracker, the key, the Lead's access, the core team, and the specialty bots, including any changes to the templates, and include the environments and pipeline findings, the merge policy, and open questions. After a yes:
1. Write `projects/<project>.md` from `projects/_template.md`. Fill in **Environments and pipeline** from the discovery step, keeping source files and any open questions. Fill in **Merge policy** with the maintainer's choices, leaving auto-merge off unless they explicitly opted in. Check that it contains no secret values.
2. Create a `bots/<bot-name>/` folder for each bot. Write `bots/<bot-name>/ROLE.md` from the template plus the agreed changes, or from the agreed scope if there was no template. Replace every placeholder using the project file, and record the template used and the changes in that project file. Leave the original templates unchanged.
3. Create the bots and point them at the project file.
