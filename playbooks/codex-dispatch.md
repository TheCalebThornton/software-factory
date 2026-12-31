# Codex dispatch

Use this playbook with the project's policy and the shared [handoff](handoffs.md) and [proof](proof.md) formats.

## Dispatch from one Lead chat

1. Use one Lead chat as the operator's point of contact. An approved plan or an exact assignment defines the scope. Proceed with the routine steps covered by the project's policy, including tracker routing, implementation, PR creation, reviews, and fixes. Surface actual permission or scope blockers in the Lead chat.
2. Give Dev the ticket, acceptance criteria, dependencies, required reviewers, and expected proof. Use a dedicated worktree for each implementation ticket. Recover an in-flight ticket's existing owner, worktree, branch, and PR before starting another session.
3. Record the ticket, role, worker chat reference, branch, PR, current commit, evidence, and next action in the tracker or on the PR as they become available. Keep the worker chat reference in Lead while the worker is running so Lead can collect the result.

## Collect and report results

- While the Lead turn is active, wait for the worker to finish and read its final report. For native subagents, collect the results returned to the parent. For separate Codex tasks or worktree chats, use the client's available task status and result tools, then read the durable handoff if needed.
- Have workers finish each assignment with a structured return report or verdict. Record it on the ticket or PR where applicable. Lead owns the next action and reports back in the same chat when the PR opens, a review blocks it, a decision is needed, or it is ready for merge.
- If work will outlast the turn, use an authorized follow-up in the same Lead chat where supported. Record how to resume by ticket and worker reference. On resumption, reconcile the worker result with the tracker and PR before dispatching again. When the client cannot resume or reach a worker, report the blocker and the action needed in Lead.

## Review, fix, and retest

1. When Dev returns the PR, exact commit, and proof, dispatch independent QA and any required specialists. Reviewers verify the exact PR head. Use a separate checkout when runtime verification needs one.
2. Read each explicit verdict and its evidence. An explicit failure in a review comment remains blocking even if GitHub displays the review state as `COMMENTED`. Match verdicts by ticket, PR, commit, and reviewer. Check for existing results and active workers before repeating a dispatch.
3. Report a failed verdict in Lead and route the required fixes to the same owner, branch, and PR. After a fix changes the head, collect fresh verdicts for that commit. Escalate unresolved blockers, reviewer disagreements, or repeated failures at the project's limit.
4. Verify required review and proof against the current head and follow the project's merge policy. With auto-merge off, report the PR and evidence as ready for the maintainer's manual merge. A branch update that changes the head requires fresh verification.

## Refresh an existing factory

Reload the Lead instructions, project policy, preferences, and this playbook in the existing Lead chat. Update only the affected rendered role prompts and pass their current instructions to resumed workers when needed. Recover open work from the tracker and PR. Use the setup skill when provisioning a new project.

For a no-write rehearsal, use an existing review or synthetic handoff. Check that Lead reports a failed verdict and identifies the same Dev owner and PR, requires a fresh review when the head changes, and reports the final result in the original Lead chat.
