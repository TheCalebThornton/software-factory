---
name: factory-setup
description: Use when standing up the software factory for a new project. Analyzes the workspace or repository and proposes the whole factory, including the tracker, team, environments, and merge policy, for the person to confirm. Then creates projects/<project-slug>/ in the factory home and creates the bots.
---

# Factory setup

Run this once per new project, reusing the person's factory home: their own fork or copy of this repository. One factory home can hold several projects. Use the refresh section below to update existing bots. Analyze first and propose the whole factory, so the person mostly confirms or tweaks it. Don't create anything until the person confirms the final proposal.

## 0. Find the factory files
Find the person's existing factory home: a local checkout of their own fork or copy of the software factory repository. It contains role templates in `bots/_core/` and `bots/_specialty/`, the project form in `projects/_template/`, and the playbooks in `playbooks/`. Look relative to this skill (`../../`), in the location the person names, or in a known factory checkout.

If only this skill's folder was installed, for example with `npx skills add`, ask the person which factory home to use. If they have none, offer to help them create their own copy of `https://github.com/TheCalebThornton/software-factory`, or to clone an existing copy. A factory home on disk is required for local setups; use absolute paths where your tool requires them, or workspace-relative paths/manifests when supported (see **Platform setup** below).

**Check which factory home this is.** Run `git remote -v` in the factory home.
- It is the **upstream template** if `origin` points to `TheCalebThornton/software-factory` (any HTTPS or SSH form), or if the checkout is the template repository itself. Never commit or push anything from setup into the template.
- Otherwise, treat a separate repository owned by the person, such as their fork or a private copy, as **their own copy**. If there is no `origin`, the factory home isn't a git repository, or it's unclear which one it is, ask the person; don't commit until you know.

If it's the upstream template, explain now that project folders belong in the person's own copy, and offer to help create a fork or a private copy. Lead with forking; if their project details are private, recommend a private mirror (a new private repository containing a push of the template), because GitHub keeps forks of public repositories public. Add the template as an `upstream` remote in the new copy. Create repositories or push only with the person's approval. If they create a copy, use it as the factory home from then on. If they want to decide later, ask again in step 4 before creating files.

Don't invent templates or playbooks from memory.

## 1. Analyze the workspace
Analyze the project's workspace, read-only. If the person names a project repository, use that repository through an existing checkout or read-only access. If the current workspace is the factory home, check sibling repositories next to it. If there are none or it's unclear which ones to use, ask which workspace or repositories make up the project, unless the person describes a new project. Don't mistake the factory's own files for the project's code.

**Multiple repositories** – detect sibling repositories in the current workspace, its parent folder, or nested folders, one level deep, by looking for git repositories. Suggest which ones seem related through docs, dependencies, or shared services, but don't assume every sibling belongs to the project. Include the likely ones in the proposal and ask the person there whether the project spans any others. A repository may also belong to another project. Analyze each proposed repository on its own base branch, and record which repository each finding comes from.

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
- **Conventions** – code style and formatting configs, such as linters and editor configs, and conventions documented in contributing guides.
- **Activity** – number of contributors from git history, and recent commit volume, for example over the last 90 days. Record counts only. If a tracker is already connected, check the backlog size read-only.

If the workspace is empty or new, ask the person for a short description of what they want to build and who will use it. Infer the project from that description. Use the same fallback if the workspace can't be read.

## 2. Present one proposal
Present a single proposal. Open with: "Looks like you're working on <inferred product type and purpose>," followed by the evidence as file names. Then include:
- **Project basics** – propose a project name that the person can keep or change, plus users and every repository the project spans, with each repository's role and base branch. Tell the person explicitly: "The project name you choose becomes the folder `projects/<project-slug>/` in this factory. Your bots will refer to that folder for this project's preferences." Show the actual slug. To make a slug, lowercase the name, replace spaces and other characters with hyphens, and remove extra hyphens at the start or end. If that folder already exists, ask for a different name; never overwrite an existing project.
- **Multiple repositories** – ask: "Does this project span any other repositories?" Show other detected sibling repositories so the person can add, remove, or list repositories in their reply.
- **Tracker** – your guess: Linear, Jira, Notion, GitHub Issues, or another tracker with a connector, plus the team or project key, for example `ABC`. For GitHub Issues, use the repository `owner/repo` and any optional GitHub Project board. For Notion, name the database used as the board and check that the Notion connector exists and the database is shared with it. Mark it unknown if there's no evidence. The person may use two trackers, for example GitHub Issues for bugs and Linear for planning; if so, include which tickets each one holds. Include any gaps in the chosen tracker playbook, such as status names or labels, in the combined list of questions for the person.
- **Core team** – always included. Use the templates found in step 0:
  - **Lead** (`bots/_core/lead.md`) – the only bot the person talks to, except for direct design discussions with the Architect; tickets and assignments still go through the Lead. Plans, routes work, names the required reviewers for each ticket, and never writes code.
  - **Dev** (`bots/_core/dev.md`) – implements tickets through isolated implementation agents (one per ticket), opens pull requests with proof, and works with reviewers in the review loop until every required review passes.
  - **QA** (`bots/_core/qa.md`) – does Dev QA on pull requests, testing and reviewing work it didn't write, and tries to break it.
- **Number of Devs** – suggest a number and explain why. Suggest one for a small or solo codebase. Suggest two when there are clearly separable areas, such as frontend and backend or several modules, or when there's a large backlog. Rarely suggest more than three. Say that more Devs cost more tokens and need more coordination. When suggesting several, name the area each would cover.
- **Specialty bots** – list each suggested role with a one-line reason, using the template library found in step 0 and the table below.
- **Lead's board access** – propose **create and assign**: the Lead proposes a plan and, after the person's approval, creates tickets and assigns them. Mention **read only** as the alternative, where the Lead only reads the board and suggests tickets.
- **Merge policy** – propose auto-merge **off**, so the person approves every merge. Show the proposed protected paths and the branch protection status from step 1, and ask the person to confirm them as part of this proposal. Say that the maintainer can opt in to auto-merge and accept, change, or drop any default in `playbooks/merge-policy.md`.
- **Environments and pipeline** – summarize each repository's CI provider, environments, cloud services, and test commands found, with source files. Group repositories that share the same setup. Include where Dev QA runs (a pull request preview or local build) and where End User Testing would run after deployment (UAT or staging). List the gaps.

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
Ask the person, in the same message as the proposal, to confirm everything or change anything in one go. In that message, also ask only about what couldn't be inferred or conflicts, such as the tracker key, the UAT URL, test accounts, or who approves production deploys. Skip questions about environments or features the project doesn't have. For an offline project, such as an offline game, record how builds are tested and delivered instead. Anything still unanswered goes into `project.md` as an open question. If the chosen tracker has no connector, ask the person how they want to proceed.

End the message by offering: "Want to see or tweak any role template?" Don't walk through every template by default.
- Use the template linked in the table or find another matching template in the `bots/_specialty/` folder found in step 0. Every additional Dev uses `bots/_core/dev.md`.
- When the person asks to see a template, show a short summary or the full template: purpose, what it owns, what it must not touch, and how it works. Record any changes they want.
- If a role has no template, show a draft of one line saying what the bot owns and what it must not touch, and ask the person to confirm or change it.
- If the maintainer opts in to auto-merge, show the defaults from `playbooks/merge-policy.md`: bug fixes and small tech-debt changes, up to about 200 changed lines and 10 files, no new features, dependencies, or public API changes, the default protected areas, required CI checks, Dev QA with evidence, no blocking specialty findings, the Lead as merger, updates to the branch before merging, the repository's merge method, and a daily summary. They can accept, change, or drop any default, including eligible change types (for example, adding docs or dependency patch updates). Auto-merge never happens if CI is failing or the Lead is unsure. The Lead still assigns required reviewers, including QA, and does its pre-merge check. If the maintainer doesn't explicitly opt in, keep auto-merge off.

## 4. Confirm and create
If the person confirmed the proposal, including when they only supplied missing details, use that as the final confirmation. If the person changes the project name, show the resulting folder name. If they add repositories, analyze those repositories first. If they made other changes, show a short updated summary and wait for a yes. After a yes:
1. Recheck which factory home this is, as in step 0. If it's still the upstream template, offer again to help create the person's own copy and switch to that copy if they agree. Only if they decline, keep the template's `.gitignore` and create the folder there locally and untracked. In their own copy, remove the `projects/*` ignore rule, its matching `!projects/_template/` exception, and the comment that explains only those rules from that copy's `.gitignore`. Keep every other rule. Create `projects/<project-slug>/` by copying `projects/_template/project.md` and `projects/_template/preferences.md`. Store project configuration only here, never in a product repository.
2. Fill in `project.md` with every repository and its role, base branch, environments, and pipeline, keeping source files and any open questions. Fill in **Merge policy** with the protected paths and branch protection the maintainer confirmed. If the maintainer opted in to auto-merge, record every merge setting they accepted, changed, or dropped. Leave auto-merge off unless they explicitly opted in.
3. Link only the chosen tracker playbooks: `playbooks/trackers/linear.md`, `playbooks/trackers/jira.md`, `playbooks/trackers/notion.md`, or `playbooks/trackers/github-issues.md`. For another tracker, copy `playbooks/trackers/other.md` to `projects/<project-slug>/tracker-<tracker-name>.md`, fill it in, fix its relative links to the shared playbooks or make them absolute, and link that copy. Usually link one tracker playbook. If the project uses two, link both and record what each tracker is used for.
4. Fill in `preferences.md` with discovered and agreed conventions, things to never do, and test commands per repository. Only if the person customized a role, record just that difference under **Role customizations**. Don't write per-bot files or full role definitions into the project folder.
5. Create or configure the team using the matching platform guide below (**Platform setup**). Apply any agreed customizations from `preferences.md` and replace every placeholder (`{{project_name}}`, `{{project_folder}}`, `{{playbooks_folder}}`). Use absolute paths without trailing slashes where the tool requires them, or workspace-relative paths/manifests when supported. For a role without a template, create a self-contained definition from the agreed scope and the shared handoff, core rules, and project files sections of an existing template. Make sure no placeholders remain, leave the original templates unchanged, and record each role in the **Team** roster in `project.md`. Check that the project folder contains no secret values.
6. Check the project folder again for secrets, credentials, and personal data. If you find any, remove the unsafe content before committing; if you can't, stop and tell the person.
   - **Person's own copy:** stage only `projects/<project-slug>/` and `.gitignore` (if changed), and review the staged diff. Commit it with a clear message, such as `Add <project name> software factory`. Push to the person's own copy only if they already told you to push; otherwise, ask whether to push. Their own repository is the backup for this project; recommend a private copy if the details are private, and warn them if the copy is public. If the factory home isn't a git repository, tell the person the folder isn't under version control.
   - **Upstream template, person declined to make a copy:** don't change `.gitignore`, and don't stage, commit, or push anything. Confirm the folder is ignored with `git check-ignore projects/<project-slug>/project.md`. Warn the person that this local folder isn't backed up.

## Platform setup
Read only the guide that matches the tool running this skill:

| Tool | Guide | How roles are configured |
|---|---|---|
| **Grokbot (Grok Build)** | [references/grokbot.md](references/grokbot.md) | Persistent bot profiles, one cloud agent per ticket, connectors & routines |
| **OpenAI Codex** | [references/codex.md](references/codex.md) | `AGENTS.md`, rendered role prompts, isolated Codex tasks/worktrees |
| **Claude (Code & Desktop)** | [references/claude.md](references/claude.md) | `CLAUDE.md`, `.claude/agents/*.md` subagents (or Desktop Projects), hooks & MCP |
| **Google Antigravity** | [references/antigravity.md](references/antigravity.md) | `AGENTS.md`/`GEMINI.md`, `.agents/agents/*.md`, `hooks.json`, subagents/`/swarm` |


## Refresh bot descriptions from templates
When the person asks, or when you notice after a factory update, offer to refresh bot descriptions from templates. Pulling template updates from upstream updates shared templates and playbooks in the factory home, but it doesn't change existing bots.

1. Use the team roster in the project's `project.md` to find each bot and its template.
2. For each bot, fill in the current template with the project's values and reapply the customizations from `preferences.md`.
3. Show the person what would change, including any existing description text that would be removed.
4. After the person approves, update the selected bots. Don't create a new project or new bots during a refresh. Custom roles without a shared template keep their existing descriptions; review those manually.
5. Update any absolute paths in the project's files if the factory home has moved.
