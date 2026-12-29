# {{project_name}}

- **Name:** {{project_name}}
- **Description:**
- **Users:**
- **Repository:** {{repo}}
- **Base branch:** {{base_branch}}
- **Tracker:** {{tracker}} (Linear, Jira, Notion, GitHub Issues, or other; for Notion, include the database URL)
- **Tracker key:** {{tracker_key}} (for GitHub Issues, `owner/repo`)
- **Tracker playbook:**
- **Second tracker (optional):** (none, or the second tracker, its key or repository, and its tracker playbook; state which work each tracker holds)
- **Tracker overrides:** (status or label mappings that differ from the tracker playbook, or none)
- **Lead board access:** {{lead_board_access}} (create and assign after approval, or read only)

## Playbooks

- **Every project:** `playbooks/handoffs.md`, `playbooks/proof.md`, and `playbooks/merge-policy.md`.
- **Tracker-specific:** bots read only the tracker playbooks listed above, and no other files in `playbooks/trackers/`.

## Environments and pipeline

Cite the source file for discovered details, or write "person" for details the person supplied. Write "unknown" or "not applicable" where appropriate. Never record secret values.

- **CI provider:**
- **CI workflows:**

| Workflow or config file | Trigger | Jobs and checks |
|---|---|---|
| | | |

- **PR flow:**
  - **Where pull requests are opened:**
  - **Target branch:** {{base_branch}}
  - **Branch and release flow:**
  - **Required checks and reviews:**
  - **Code owners and PR template:**

| Environment | Purpose | URL | How it deploys | Who approves |
|---|---|---|---|---|
| | | | | |

- **Cloud provider and services:**
- **Test commands:**
  - **Build:**
  - **Lint and static checks:**
  - **Unit:**
  - **Integration:**
  - **End-to-end:**
- **Dev QA runs in:** (PR preview or local build)
- **End User Testing runs in:** (UAT or staging environment name and URL, or not applicable)
- **End User Testing owner:** (the End User Testing bot, or none)
- **Test data and accounts:** (data setup, account roles or identifiers, and the names and storage locations of credentials only)
- **Other secrets:** (names and storage locations only)
- **Open questions:**
  - None yet.

## Merge policy

Write the maintainer's final choices here. These are the only merge rules bots follow for this project; see `playbooks/merge-policy.md` for suggested defaults. Auto-merge is off unless the maintainer opts in. Never auto-merge if CI is failing or the Lead is unsure.

- **Auto-merge:** off
- **Low-risk change types:** (for example bug fixes and small tech debt, with the ticket labels or types used; optionally docs or dependency patch updates)
- **Size thresholds:** (maximum changed lines and maximum changed files, or no limit)
- **Additional Low-risk conditions:** (for example no new features, new dependencies, or public API changes)
- **Protected areas and paths:**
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

## Core team

### Lead
- **Bot folder:**
- **Template used:**
- **Owns:**
- **Must not touch:**
- **Changes from template:**

### Dev
- **Bot folder:**
- **Template used:**
- **Owns:**
- **Must not touch:**
- **Changes from template:**

### QA
- **Bot folder:**
- **Template used:**
- **Owns:**
- **Must not touch:**
- **Changes from template:**

## Specialty bots

Repeat this block for each specialty bot. Write "None" if there are none.

### {{role}}
- **Bot folder:**
- **Template used:**
- **Owns:**
- **Must not touch:**
- **Changes from template:**

## Domain rules

- None yet.
