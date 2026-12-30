# Software Factory

A reusable template for running a team of AI agents that plan, build, test, and review software for your projects. It's not tied to one AI tool: the bots and skill are plain Markdown, so they work with any agent that supports skills.

## Get started

1. **Fork this repo** to your own GitHub profile. Your fork is your factory: it holds every project's setup and preferences, with version history, sync across machines, and rollback.
   - GitHub keeps forks of public repos public. For a private factory, create an empty private repo, then run `git clone https://github.com/TheCalebThornton/software-factory.git my-factory && cd my-factory && git remote rename origin upstream && git remote add origin <your-private-repo-url> && git push -u origin main`.
   - Just trying it out? Clone this repo instead. Nothing you set up gets committed here.
2. **Install the setup skill** from your fork:
   - Ask your agent to save `skills/factory-setup/SKILL.md` as a skill, run `npx skills add <you>/<your-fork> --skill factory-setup`, or copy the `skills/factory-setup/` folder into your agent's skills folder.
   - **Google Antigravity:** this repo is also a ready-to-use plugin (`plugin.json`, `skills/factory-setup/`, starter `agents/lead.md`, `dev.md`, `qa.md`, and a `hooks.json` guard blocking direct pushes to `main`/`master`). Install it directly without publishing to a marketplace:
     `agy plugin install https://github.com/<you>/<your-fork>` (or `agy plugin install ./<your-fork>` from a local clone).
3. **Run `factory-setup`** from your project's workspace. It reads the code, proposes the team, tracker, environments, and merge rules, and asks only about what it couldn't figure out. After you confirm, it creates `projects/<your-project>/` in your fork and the bots.
4. **Get updates** with `git fetch upstream && git merge upstream/main`. Updates never touch your project folders.

## The team

**Core team**: every project gets these three.

| Bot | Owns |
|---|---|
| Lead | Planning, routing, and talking to you. Never writes code. |
| Dev | Implementing tickets and opening pull requests with proof. |
| QA | Testing and reviewing pull requests it didn't write. |

**Specialty bots**: setup suggests the ones that fit your project, and you can add any role.

| If the project... | Suggested bots |
|---|---|
| Is fintech, SaaS, or handles money or customer data | [Security Auditor](bots/_specialty/security-auditor.md), [PII and Data Handling](bots/_specialty/pii-data-handling.md), [Performance](bots/_specialty/performance.md), [Compliance](bots/_specialty/compliance.md) |
| Has a user-facing UI | [UI/UX](bots/_specialty/ui-ux.md) |
| Is a game | [Game Designer](bots/_specialty/game-designer.md), [Art](bots/_specialty/art.md), [Sound](bots/_specialty/sound.md), [Music](bots/_specialty/music.md) |
| Has a deployed environment where end users matter | [End User Testing](bots/_specialty/end-user-testing.md) |
| Runs services in production | [DevOps/Infra](bots/_specialty/devops-infra.md), [Observability](bots/_specialty/observability.md) |
| Has heavy docs or an audit trail | [Auditor/Docs](bots/_specialty/docs-auditor.md) |
| Has big features that cut across several systems | [Architect](bots/_specialty/architect.md) |
| Has a large or parallel backlog | [A second Dev](bots/_core/dev.md) |
