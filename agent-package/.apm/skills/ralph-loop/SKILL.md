---
name: ralph-loop
description: "Repeat a bounded task one verified unit at a time. Use for autonomous work queues, iterative improvements or checks with explicit completion, recovery and stop conditions."
argument-hint: "<task and scope> [--max-iterations N] [--max-duration 60m] [--max-retries N] [--max-no-progress N] [--resume]"
---

# Run a bounded work loop

Repeat only the requested task within its scope, permissions, exclusions, checks and reporting rules. Define one verifiable unit and the completion condition. If a named workflow is unavailable, require a supplied equivalent or report the gap. Repetition grants no authority. Selection alone stays read-only and stops with the result.

**Interactive by default, including parent delivery and fresh chats.** Keep progress in conversation. No checkpoint reads or writes, digests, run locks, runner confirmation or automatic replay. Leave old state untouched. A legacy `run.lock`, handoff or saved status alone neither blocks work nor proves ownership or permission. Only explicit durable requests, `--resume` and scheduled jobs use [durable recovery](#durable-recovery) before work.

## Bounds

Use one reliable clock and deadline across helpers. Defaults: `--max-iterations 10`, `--max-duration 60m`, `--max-retries 2` additional attempts per failed action, `--max-no-progress 2` consecutive units without verified progress. Accept finite positive integers (zero allowed for retries), duration with `s`, `m` or `h`. Reject invalid limits; respect stricter host limits. Check before each unit, retry and consequential action. Allow time for verification and delivery. Count execution starts including failures, not selection or checks within a unit. Only verified advances reset no-progress.

## Find, do, deliver

1. **Find once.** Check applicable instructions, scoped queue, dependencies, live issue/PR and prior delivery, repository, worktree, branch, target, HEAD, staged and unstaged diffs, untracked content and active owners together. Reuse current evidence. Prefer known unfinished work over new items: match the obligation, base and exact edits to reliable ownership evidence. Preserve unrelated work. Pause affected work for competing writers, real Git or runner locks, unexplained overlap or ambiguous ownership; name the conflict.
2. **Do the next missing step.** Keep one capable owner. Group related changes and tests; no routine planning, handoffs or reselection mid-unit. Check against project and CI pins, run mandatory checks, fix attributable failures in this unit and rerun affected checks without weakening assertions. Review the exact patch against criteria and exclusions. Obtain required independent review; reuse only results covering the same base, changes, criteria and checks. No PR needed for internal review.
3. **Deliver promptly.** For issue delivery, commit each isolated verified unit, push only to the authorized working branch and report per effective directives. Honor `--no-commit`, `--no-push` and all other exclusions. Combine Git steps, confirm effects and report criterion evidence and gaps. Never duplicate delivery. Inspect uncertain outcomes before retrying; retry only confirmed transient failures or a changed approach supported by evidence.
4. **Continue.** Update only changed facts. Finish actionable criteria, then take the next eligible unit in the original scope. Skip unchanged blockers and waits, not independent work. Check whether a missing prerequisite is itself deliverable. Stop when the objective is proven, no safe action remains or a limit binds. Never poll, nest loops or self-schedule.

For requested consultation, honor the trigger, role, model and limits. Count attempts before dispatch by stable unit and overall, including interruptions; keep decisions across retries. Missing required advice pauses affected work. Advice is not progress, approval or a retry allowance.

## Parent issue delivery

With `address-issue` and `next-issue`, retain the parent tree and working branch across children. Carry forward verified decisions, not proposed approval gates. Check the parent's own obligations after descendants. Report material choices, rationale and impact by issue. No premature closure: require integration, checks, evidence, approvals, dependencies and reporting.

Hand off the branch by default. Only explicit `--pr` or equivalent permits PR creation (including drafts), subject to delivery restrictions. Once required branch work passes, create or update one consolidated PR if requested, with final revision, criterion results, evidence, decisions and gaps. Confirm URL and head or report failure and provide the draft text. Merge, auto-merge and direct integration each need separate explicit user authorization for that target.

## Durable recovery

Only in the opt-in modes above. `--resume` requires an existing valid checkpoint; stop before mutation if missing. Scheduled jobs require runner-enforced exclusion, private storage, timeout and finite overall limits; see the [user guide](./user-guide.md).

1. Pin one safe private record to the objective, even when narrowed to a child. Use the supplied location or, for a parent, `ralph-loop/<numeric-parent>.json` under `git rev-parse --absolute-git-dir`. Reject redirects and tracked paths. Never publish state or secrets. Bootstrap only on confirmed absence without `--resume`; preserve and stop on unreadable, corrupt or conflicting state.
2. Validate repository, root, worktree, branch, target, scope and current authorization. Reconcile criteria, ancestry, local and remote changes, checks, reports, PRs and pending effects against live evidence. Never replay from stored flags. Match interrupted work by unit, obligation, pre-edit HEAD and exact delta, not issue alone. Resume the first missing step without double counting. Preserve exclusions, retry, no-progress, consultation and overall budgets; reset only per-invocation time and iteration allowances.
3. Save versioned JSON before effects, after verification and at safe stops. Include identity, deadline, counts, pending consultations, unit, phase, base, staged/unstaged fingerprints and untracked hashes, per-issue decisions, criterion evidence, receipts and next intent. Combine each result with the next intent; skip unchanged saves.
4. Use runner atomic update or short exclusive `checkpoint.guard` handle through comparison, atomic replacement and read-back; always release. Compare expected digest or absence, keep the previous valid record recoverable and verify bytes, identity and fields. On error pause delivery: accept verified intended bytes, retry only a corrected or transient save against unchanged original within budget. Otherwise preserve state, report sanitized operation, error code, comparison and next check. Never retry delivery to fix storage or silently downgrade.

## Stop and report

For issue work, lead with implementation, verification and delivery by issue, then give the loop stop reason separately. A wait for review, integration or closure is not partial implementation. If all requested changes are present but a required check lacks evidence, say "Implementation complete; verification pending" and name the check. Do not infer parent completion from individual results.

Return `COMPLETE` only with proof, `AWAITING_APPROVAL` for human decisions or integration alone (cite gates and recommend scoped decisions), `BLOCKED` for known prerequisites, `INDETERMINATE` for insufficient evidence, `FAILED` for unrecoverable errors, `NO_PROGRESS` or `LIMIT_REACHED` for exhausted bounds. Include objective, iterations, limits, verified outcomes, withheld or failed actions, remaining work and resume condition. Keep required task reports.

For automation end with one JSON object containing `status`, `iterations`, `progress`, `remaining` (`true`, `false` or `null`), `nextAction` and `checkpoint` (reference or `null`).

See [issue delivery](./examples/issue-delivery.md), [simplification](./examples/code-simplification.md) and [status checks](./examples/status-check.md).
