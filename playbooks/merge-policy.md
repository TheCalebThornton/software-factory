# Merge policy

## Defaults and project choices

This playbook defines default merge rules. Each project's maintainer decides what counts as Low risk and whether auto-merge is on. During setup, the maintainer can accept, change, or drop any default below. Auto-merge is **off** unless the maintainer opts in.

The **Merge policy** section of `projects/<project-slug>/project.md` is the authority for that project. Follow that section, not these defaults.

**Safety floor:** never auto-merge a change if CI is failing or if the Lead is unsure. Treat it as Standard and ask the person.

## Default tiers

**Low risk** – by default, a bug fix or a small tech-debt cleanup with no behavior change beyond the fix. By default, all of these must be true:

1. The ticket is labeled or typed as a bug or tech debt. A maintainer may add other types, such as documentation changes or dependency patch updates.
2. The diff is small: at most about 200 changed lines and at most about 10 files, counting additions and deletions.
3. It adds no new features, new dependencies, or public API changes.
4. It touches no protected areas.
5. All required CI checks are green.
6. Dev QA passed with evidence.
7. No specialty reviewer (Security Auditor, PII and Data Handling, Compliance, or others) raised an unresolved blocking finding.

**Standard** – everything else. Standard changes need the person's approval. Default to Standard whenever the Lead is unsure or any required information is missing. Check the actual diff, not just the ticket label.

## Default protected areas

- Authentication, authorization, and permissions
- Payments and money movement
- Personal data handling
- Database migrations and schema
- Infrastructure, CI, and deploy configuration
- Security configuration
- Secrets

Add the project's own protected paths. These categories apply based on what the change does, even if the file isn't in a listed path.

## Classifying and merging

1. The Lead classifies each pull request and records the tier and the reason on the ticket and the pull request. Include the commit it classified.
2. Before merging, recheck the project's conditions against the current commit. If the pull request changed, classify it again.
3. If auto-merge is on for the project and the change meets every Low-risk condition in `projects/<project-slug>/project.md`, the merger named in `projects/<project-slug>/project.md` (by default, the Lead) may merge it. Otherwise, ask the person.
4. Use the repository's normal merge path and the project's merge method (squash or merge), after the branch is up to date with its target. If updating the branch changes the commit, recheck the conditions before merging.

## Reporting and control

- By default, the Lead sends the person a summary of every auto-merge, daily or after each merge, as set in `projects/<project-slug>/project.md`. Include each pull request link and the reason it was merged.
- The person can turn auto-merge off at any time or veto a tier classification. A veto makes the change Standard, pending the person's approval. Record the person's decision in `projects/<project-slug>/project.md` or on the ticket, as appropriate.
- A revert is, by default, a normal Standard change.
- Production deploys still follow the DevOps rules and require human approval, unless the project says otherwise. If merging would automatically deploy to production, apply those same production approval rules before auto-merging.
