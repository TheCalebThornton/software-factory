---
name: factory-setup
description: Use when standing up the software factory for a new project. Analyzes the workspace or repository and proposes the whole factory, including the tracker, team, environments, and merge policy, for the person to confirm. Then writes projects/<project>.md and creates the bots.
---

# Factory setup

Run this once per new project, from a fresh copy or checkout of the template. Analyze first and propose the whole factory, so the person mostly confirms or tweaks it. Don't create anything until the person confirms the final proposal.

## 0. Find the factory files
This skill reads role templates from `bots/_core/` and `bots/_specialty/`, the project form `projects/_template.md`, and the playbooks in `playbooks/`. Look for them relative to this skill (`../../`) or in the current checkout of the template.

If they're missing, for example because only this skill's folder was installed with `npx skills add`, tell the person and offer two options:
- Clone the template, `https://github.com/TheCalebThornton/software-factory` or their own copy, and work from that checkout. This is the recommended option.
- Read the files read-only from that repository's default branch for this session.

Don't invent templates or playbooks from memory.

## 1. Analyze the workspace
Analyze the project's workspace or repository where this skill is run, read-only. If the person names another project repository, use that repository through an existing checkout or read-only access. If the current workspace contains only the factory template, ask which project repository or workspace to analyze, unless the person describes a new project. Don't mistake the factory's own files for the project's code.

Skip dependency folders, build output, and generated files. Keep track of the source file for each finding, and mark missing or conflicting information as unknown.
- **Product** – README and docs: what the product is, who uses it, and how to build and run it.
- **Stack** – package manifests and dependencies, such as `package.json`, `pyproject.toml`, `go.mod`, `Cargo.toml`, `Gemfile`, `pom.xml`, Gradle files, `project.godot`, and Unity or Unreal project files. Identify languages and frameworks.
- **Structure** – folders, separable areas such as frontend and backend, modules, user interface, and assets such as images, audio, and 3D models.
- **Data** – data models and schemas, looking for payments or money and fields that could contain personal data.
- **CI config** – `.github/workflows/`, `.gitlab-ci.yml`, `Jenkinsfile`, `azure-pipelines.yml`, `.circleci/`, `bitbucket-pipelines.yml`. Record each workflow's triggers, jobs, and checks.
- **Branch and PR flow** – default branch, release branches, branch naming, which branches pull requests target and how changes are promoted between branches, CODEOWNERS, and pull request templates. Check available read-only repository settings for required checks and reviews.
- **Merge safety** – propose protected paths found in the repo, such as auth, payments, personal data, migrations, infrastructure, and CI directories. Check branch protection status through read-only repository settings, and find the default merge method. Mark anything you can't read as unknown.
- **Deploy and infrastructure** – Dockerfiles, Docker Compose, Kubernetes and Helm, Terraform, CDK, CloudFormation, Pulumi, serverless configs, Vercel, Netlify, Fly, and deploy scripts or build definitions for downloadable products.
- **Environments** – environment names in workflows and configs, such as dev, staging, UAT, and prod, plus preview environments and their URLs. Record how each one deploys.
- **Cloud providers and services** – infer from CI deployment settings, infrastructure code, SDKs, and config files. Separate explicit evidence from inferences.
- **Test commands** – build, lint, unit, integration, and end-to-end commands from package scripts, Makefiles, build files, and CI jobs.
- **Secrets** – never read or record secret values. Don't open `.env` files, private keys, or credential files, and don't dump CI or cloud secrets. Record only secret names and where they live, such as a CI secret name or a secrets manager entry. Redact any credentials in URLs or other files.
- **Git** – the git remote, default branch, and local branches. Use the default branch as the proposed base branch unless the docs or branch flow indicate another one.
- **Tracker hints** – Linear, Jira, Notion, or GitHub Issues links and ticket keys in branch names, commits, issue and pull request templates, and docs. Check whether a matching connector exists. Don't infer a tracker from a key alone if it could belong to several trackers. If there are no other tracker hints and the repo is on GitHub with issues enabled, propose GitHub Issues, checking access through the GitHub connector or `gh`.
- **Activity** – number of contributors from git history, and recent commit volume, for example over the last 90 days. Record counts only. If a tracker is already connected, check the backlog size read-only.

If the workspace is empty or new, ask the person for a short description of what they want to build and who will use it. Infer the project from that description. Use the same fallback if the workspace can't be read.

## 2. Present one proposal
Present a single proposal. Open with: "Looks like you're working on <inferred product type and purpose>," followed by the evidence as file names. Then include:
- **Project basics** – project name, users, repository, and base branch.
- **Tracker** – your guess: Linear, Jira, Notion, GitHub Issues, or another tracker with a connector, plus the team or project key, for example `ABC`. For GitHub Issues, use the repository `owner/repo` and any optional GitHub Project board. For Notion, name the database used as the board and check that the Notion connector exists and the database is shared with it. Mark it unknown if there's no evidence. The person may use two trackers, for example GitHub Issues for bugs and Linear for planning; if so, include which tickets each one holds. Include any gaps in the chosen tracker playbook, such as status names or labels, in the combined list of questions for the person.
- **Core team** – always included. Use the templates found in step 0:
  - **Lead** (`bots/_core/lead.md`) – the only bot the person talks to. Plans, routes work, names the required reviewers for each ticket, and never writes code.
  - **Dev** (`bots/_core/dev.md`) – implements tickets through cloud agents, opens pull requests with proof, and works with reviewers in the review loop until every required review passes.
  - **QA** (`bots/_core/qa.md`) – does Dev QA on pull requests, testing and reviewing work it didn't write, and tries to break it.
- **Number of Devs** – suggest a number and explain why. Suggest one for a small or solo codebase. Suggest two when there are clearly separable areas, such as frontend and backend or several modules, or when there's a large backlog. Rarely suggest more than three. Say that more Devs cost more tokens and need more coordination. When suggesting several, name the area each would cover.
- **Specialty bots** – list each suggested role with a one-line reason, using the template library found in step 0 and the table below.
- **Lead's board access** – propose **create and assign**: the Lead proposes a plan and, after the person's approval, creates tickets and assigns them. Mention **read only** as the alternative, where the Lead only reads the board and suggests tickets.
- **Merge policy** – propose auto-merge **off**, so the person approves every merge. Show the proposed protected paths and the branch protection status from step 1, and ask the person to confirm them as part of this proposal. Say that the maintainer can opt in to auto-merge and accept, change, or drop any default in `playbooks/merge-policy.md`.
- **Environments and pipeline** – summarize the CI provider, environments, cloud services, and test commands found, with source files. Include where Dev QA runs (a pull request preview or local build) and where End User Testing would run after deployment (UAT or staging). List the gaps.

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

Suggest only the roles that fit. For example, a fintech app usually needs a Security Auditor, PII and Data Handling, Performance, and Compliance, while a client-side offline game usually needs none of those. The person may name any role; the list is open-ended.

## 3. Review the proposal
Ask the person, in the same message as the proposal, to confirm everything or change anything in one go. In that message, also ask only about what couldn't be inferred or conflicts, such as the tracker key, the UAT URL, test accounts, or who approves production deploys. Skip questions about environments or features the project doesn't have. For an offline project, such as an offline game, record how builds are tested and delivered instead. Anything still unanswered goes into the project file as an open question. If the chosen tracker has no connector, ask the person how they want to proceed.

End the message by offering: "Want to see or tweak any role template?" Don't walk through every template by default.
- Use the template linked in the table or find another matching template in the `bots/_specialty/` folder found in step 0. Every additional Dev uses `bots/_core/dev.md`.
- When the person asks to see a template, show a short summary or the full template: purpose, what it owns, what it must not touch, and how it works. Record any changes they want.
- If a role has no template, show a draft of one line saying what the bot owns and what it must not touch, and ask the person to confirm or change it.
- If the maintainer opts in to auto-merge, show the defaults from `playbooks/merge-policy.md`: bug fixes and small tech-debt changes, up to about 200 changed lines and 10 files, no new features, dependencies, or public API changes, the default protected areas, required CI checks, Dev QA with evidence, no blocking specialty findings, the Lead as merger, updates to the branch before merging, the repository's merge method, and a daily summary. They can accept, change, or drop any default, including eligible change types (for example, adding docs or dependency patch updates). Auto-merge never happens if CI is failing or the Lead is unsure. The Lead still assigns required reviewers, including QA, and does its pre-merge check. If the maintainer doesn't explicitly opt in, keep auto-merge off.

## 4. Confirm and create
If the person confirmed the proposal, including when they only supplied missing details, use that as the final confirmation. If they made other changes, show a short updated summary and wait for a yes. After a yes:
1. Write `projects/<project>.md` from `projects/_template.md`. Fill in **Environments and pipeline** from the discovery step, keeping source files and any open questions. Fill in **Merge policy** with the protected paths and branch protection the maintainer confirmed. If the maintainer opted in to auto-merge, also record every merge setting they accepted, changed, or dropped. Leave auto-merge off unless they explicitly opted in. Check that it contains no secret values.
2. Create a `bots/<bot-name>/` folder for each bot. For additional Devs, add a block for each one to the project file. Write `bots/<bot-name>/ROLE.md` from the template plus the agreed changes, or from the agreed scope if there was no template. Replace every placeholder using the project file, and record the template used and the changes in that project file. Leave the original templates unchanged.
3. Link only the chosen tracker playbooks in the project file: `playbooks/trackers/linear.md`, `playbooks/trackers/jira.md`, `playbooks/trackers/notion.md`, or `playbooks/trackers/github-issues.md`. For another tracker, copy `playbooks/trackers/other.md` to `playbooks/trackers/<tracker-name>.md`, fill it in from what discovery found and the answers collected during review, and link that copy. Usually link one tracker playbook. If the project uses two, link both and record what each tracker is used for.
4. Create the bots and point them at the project file and the three playbooks that apply to every project: `playbooks/handoffs.md`, `playbooks/proof.md`, and `playbooks/merge-policy.md`. Tell them to read only the tracker playbooks linked in that project file.
