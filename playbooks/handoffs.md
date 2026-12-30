# Handoffs

Use these formats for every handoff, report, and review. Write "None" when a section doesn't apply. Never include secrets or personal data.

## Handoff from the Lead

Send the six sections in this order:
1. **Ticket** – tracker ID and link.
2. **Goal and acceptance criteria** – the outcome, testable conditions, and the affected repositories if the project spans several.
3. **Blockers and dependencies** – what must happen first, and who owns it.
4. **Expected proof** – what to attach; see [proof](proof.md).
5. **Required reviewers** – always QA, plus the specialty bots whose areas the change touches. Never the author.
6. **Owner bot** – the bot responsible.

Example:
```text
Ticket: ABC-42 – https://tracker.example.com/ABC-42 – Settings page loses changes
Goal and acceptance criteria: Keep unsaved settings when the user switches between settings tabs.
- Change a setting, switch tabs, and return: the change is still present.
- Selecting Save persists the settings after reloading the page.
- Selecting Cancel discards unsaved changes.
Blockers and dependencies: None.
Expected proof: Pull request with unit test output, CI results, and before/after recordings.
Required reviewers: QA, UI/UX
Owner bot: Dev
```

## Return report

The owner sends this to the Lead when work is ready for review or finished.

```text
Ticket: ABC-42
Status: Ready for review | Done | Blocked
Deliverable: Link to the pull request, document, or asset, with the commit or version
Proof: Links to the attached evidence
Summary: What changed and how it meets the acceptance criteria
Blockers: None, or what is blocked and what decision is needed
```

## Reviewer verdict

Each reviewer posts this on the pull request or deliverable and sends it to the Lead and the author.

```text
Ticket: ABC-42
Reviewer: QA
Reviewed version: Commit or asset version, and environment tested
Verdict: Pass | Fail
Findings:
- [High | Medium | Low | Critical] Location or acceptance criterion, what is wrong, and evidence
Required changes: Each change needed before this can pass, or None
Proof: Links to test output, screenshots, recordings, or scans
```

Use Fail if an acceptance criterion isn't met or a blocking finding remains. Low-severity suggestions may be listed without failing the review; mark them as optional. For a failed test, include steps to reproduce, expected behavior, and actual behavior.

## Dev review loop

1. The Lead names the required reviewers in the handoff.
2. After opening the pull request, the Dev sends the Lead a return report. The Lead routes it to every required reviewer.
3. The Dev waits until every required reviewer has posted a verdict, without polling. Reviewers and the Lead notify the Dev.
4. The Dev reads all review comments and failing checks and has the implementation agent address them on the same pull request. It replies to each comment with what changed or why not.
5. The Dev asks for re-review and updates the proof. Reviewers check the new commit. Repeat until every required reviewer passes.
6. The Dev tells the Lead the pull request is ready. For the pre-merge check, the Lead reads the summary and each reviewer's verdict, not the diff. It confirms that every required reviewer reported, the verdicts agree, and every acceptance criterion was checked. It sends any gap back to the right reviewer.
7. Merge according to the **Merge policy** in `projects/<project-slug>/project.md`. If the project has an End User Testing bot, the Lead sends it the change after deployment to UAT or staging, before production release.

Other bots that deliver work for review follow the same loop within their own roles.

## Escalation to the Lead

Escalate to the Lead when the same issue fails review three rounds in a row (or the limit set in `projects/<project-slug>/project.md`), when reviewers disagree, or when a blocker stops the work. Don't create a separate pull request to get around a review.

```text
Ticket: ABC-42
Deliverable: Link and current commit or version
Reason: Stuck review | Reviewer disagreement | Blocker
History: What failed or disagreed in each round, and what was tried
Needed decision: The question and the options, if known
```

Only the Lead talks to the person. The one exception is the Architect: the person can consult and talk to the Architect directly about big cross-system features, but tickets and assignments still go through the Lead. The Lead settles the issue or brings it to the person, then sends the decision to the affected bots.
