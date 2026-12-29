# Proof

Every pull request and deliverable carries proof. The Lead specifies the expected proof in the handoff. Use the test commands recorded in `projects/<project-slug>/preferences.md` and the environments and CI workflows recorded in `projects/<project-slug>/project.md`.

## By kind of work

| Work | Attach |
|---|---|
| Code pull request | Test output and CI results. For a bug fix, show the failure before and the successful check after, where practical. Add screenshots or recordings for visible changes. |
| UI/UX | Before and after screenshots at the supported screen sizes; recordings or test output for interaction changes. |
| Visual assets | Before and after renders of the same view, plus links to the exported files and their dimensions and formats. For a new asset, show the new render and say it's new. Add animation recordings where relevant. |
| Sound and music | Audio files with formats, lengths, and levels, plus a recording or description of where the audio plays. |
| Design docs and architecture | The design doc or decision record, linked to the ticket, with diagrams or examples where useful. Architecture docs compare at least two approaches for decisions that are hard to reverse. |
| General documentation | A documentation pull request or review report linking changes and findings to the relevant code, tickets, or decision records. |
| Infrastructure and deploys | CI output and infrastructure validation or plan output. After an approved deployment, deployment logs and health checks. |
| Observability | Dashboard screenshots or exports, redacted sample logs or traces, and results showing that new alerts fire as expected. |
| Performance | Before and after numbers, test conditions, and profiles. |
| QA report | Pass or fail verdict, the commit tested, the environment (pull request preview or local build), the result for each acceptance criterion, and test output or other evidence. Include reproduction steps for failures. |
| End User Testing | Pass or fail verdict, the UAT or staging environment, the deployed version, and screenshots or recordings of real user workflows. Include reproduction steps for failures. Use only test accounts and test data. |
| Reviewer findings | The verdict format in [handoffs](handoffs.md): reviewed version, each finding's severity and location, redacted evidence such as scans or data flow details, and required changes. Compliance findings also link to the applicable controls. |

## Rules

- The reviewer is never the author. This applies to code, assets, design docs, and documentation; the Lead assigns a different bot, and QA is always a required reviewer.
- Tie proof to the commit or version that was checked. Update it when the work changes.
- If an expected item doesn't apply, say why. A missing required item means the review can't pass.
- Redact secrets and personal data from logs, screenshots, and recordings. Use synthetic or redacted test data.
