# {{project_name}}

This file holds project facts. Commit it in your own copy of the factory, never in the template repository. Role definitions live in each bot's own description.

- **Name:** {{project_name}}
- **Description:**
- **Users:**

## Repositories

Add one row for every repository the project spans.

| Repository | Role in this project | Base branch | Local checkout (optional) |
|---|---|---|---|
| | | | |

## Trackers

| Tracker | Key or location | Tracker playbook | Used for |
|---|---|---|---|
| {{tracker}} (Linear, Jira, Notion, GitHub Issues, or other) | {{tracker_key}} | | |

- **Tracker overrides:** (status or label mappings that differ from the tracker playbook, or none)
- **Lead board access:** {{lead_board_access}} (create and assign after approval, or read only)

## Playbooks

- **Every project:** `{{playbooks_folder}}/handoffs.md`, `{{playbooks_folder}}/proof.md`, and `{{playbooks_folder}}/merge-policy.md`.
- **Tracker-specific:** bots read only the tracker playbooks listed above.

## Team

| Bot name | Bot ID | Role template |
|---|---|---|
| | | bots/_core/lead.md |
| | | bots/_core/dev.md |
| | | bots/_core/qa.md |

- **Review round limit:** 3

## Environments and pipeline

Cite the source file for discovered details, or write "person" for details the person supplied. Write "unknown" or "not applicable" where appropriate. Never record secret values. Repeat the repository block below for every repository.

### Repository: {{repo}}

- **CI provider:**

| Workflow or config file | Trigger | Jobs and checks |
|---|---|---|
| | | |

- **PR flow:**
  - **Target branch:** {{base_branch}}
  - **Branch and release flow:**
  - **Required checks and reviews:**
  - **Code owners and PR template:**

| Environment | Purpose | URL | How it deploys | Who approves |
|---|---|---|---|---|
| | | | | |

- **Cloud provider and services:**
- **Dev QA runs in:** (PR preview or local build)
- **End User Testing runs in:** (UAT or staging environment name and URL, or not applicable)
- **End User Testing owner:** (the End User Testing bot, or none)
- **Test data and accounts:** (data setup, account roles or identifiers, and the names and storage locations of credentials only)
- **Other secrets:** (names and storage locations only)

## Across repositories

- **Deployment order and dependencies:**
- **Open questions:**
  - None yet.

## Merge policy

Write the maintainer's final choices here. These are the only merge rules bots follow for this project; see `{{playbooks_folder}}/merge-policy.md` for suggested defaults. Auto-merge is off unless the maintainer opts in. Never auto-merge if CI is failing or the Lead is unsure.

- **Auto-merge:** off
- **Low-risk change types:** (for example bug fixes and small tech debt, with the ticket labels or types used; optionally docs or dependency patch updates)
- **Size thresholds:** (maximum changed lines and maximum changed files, or no limit)
- **Additional Low-risk conditions:** (for example no new features, new dependencies, or public API changes)
- **Protected areas and paths:** (name the repository when a path applies only to some repositories)
- **Required checks:** (CI checks and any testing, such as Dev QA with evidence)
- **Required reviewers and blocking findings:**
- **Branch protection:** (current status)
- **Who merges Low-risk changes:**
- **Branch update requirement:**
- **Merge method:** (squash or merge)
- **Auto-merge summary:** (sender and cadence: daily, per merge, or other)
- **Revert handling:**
- **Production deploy approval:**
- **Dropped defaults:** (defaults the maintainer removed, or none)
