# User guide: select work, deliver issues and run bounded loops

Start with a read-only preview. Once the selection looks right, run one issue or repeat until the parent is resolved. The loop also works with non-issue tasks.

## Quick start

Use one prompt at a time. Replace `example/game#120` with your parent issue. A bare `#120` works when the repository is unambiguous.

| Goal | Chat prompt |
| --- | --- |
| Preview the next issue | `/next-issue example/game#120` |
| Implement one selected issue, local only | `/address-issue /next-issue example/game#120 --no-commit --no-comment --no-artifacts` |
| Deliver one selected issue | `/address-issue /next-issue example/game#120` |
| Work through the parent | `/ralph-loop /address-issue /next-issue example/game#120 --max-iterations 5 --max-duration 45m` |
| Work through the parent and open one PR for my review | `/ralph-loop /address-issue /next-issue example/game#120 --pr` |

**Delivery is enabled by default.** An unrestricted issue execution can commit, push to the working branch, publish evidence, comment and close eligible integrated issues. No PR (even a draft) without your explicit request. Merge and auto-merge each require separate explicit permission. "Do whatever is required to close the issue" authorizes none of these actions. Preview with selection alone if you do not want changes.

These are chat instructions, not shell commands or a guaranteed slash-command parser. Install the skills you intend to use and check that the host discovers them in a new chat. If only the first slash command is recognized, name the other workflows explicitly:

```text
/ralph-loop Use next-issue to choose one ready issue under example/game#120,
then use address-issue only on that selection. Refresh after each verified unit.
Stop when the parent is resolved or no independent work can proceed.
Limit this run to 5 units or 45 minutes. Do not open a PR.
```

If the host cannot load a requested workflow, supply its instructions or stop. Do not assume that typing a second slash loaded it.

## Choose a workflow

### Understand or refine an issue

```text
/ingest-issue example/game#120
/author-issue example/game#128 --draft
/author-issue Create an issue for inventory stack splitting --draft
```

Ingestion is read-only. It returns requirements, acceptance criteria, dependencies and readiness. Draft mode prepares proposed issue content without publishing. Remove `--draft` only when you want the requested issue created or updated. For context before a conversation fork, ask the agent to return the handoff and wait for instructions.

### Select without changing anything

```text
/next-issue
/next-issue Repository: example/game
/next-issue Parent: example/game#120
/next-issue Milestone: "Inventory MVP"
/next-issue Label: "ready"
/next-issue Issues: example/game#124, example/game#126
```

The interactive default is the current repository. For automation, always specify a boundary. A parent includes nested descendants. Dependencies constrain eligibility; priority and work unblocked determine the preferred candidate. A blocked transfer issue does not prevent independent icon work.

| Result | What to do |
| --- | --- |
| `SELECTED` | Inspect the target, rationale, exclusions and expected proof. Selection does not reserve it. |
| `COMPLETE` | Stop. The result applies only to the inspected scope. |
| `BLOCKED` | Resolve the named prerequisites or decisions before retrying. |
| `INDETERMINATE` | Restore missing access or evidence. An incomplete listing is not an empty queue. |

### Address one issue

```text
/address-issue example/game#124
/address-issue /next-issue
/address-issue /next-issue example/game#120 --pr
/address-issue /next-issue example/game#120 --no-push --no-comment --no-artifacts
```

A direct reference uses the issue's normal scope, including applicable sub-issues. With `next-issue`, the parent is a **search boundary**. Only the selected issue is addressed. The last example keeps a verified commit local and suppresses uploads and comments.

| Directive | Effect |
| --- | --- |
| `--no-commit` | Leave edits local; also skip push, PR and closure |
| `--no-push` | Keep commits local; also skip PR and closure |
| `--no-artifacts` | Skip uploads, not evidence collection or reporting |
| `--no-comment` | Skip issue comments, not the user report |
| `--no-close` | Prevent explicit and automatic closure |
| `--pr` | Opt into a PR, not merge or auto-merge |

Apply the same directives to every iteration. Resolve conflicting options before starting. Open issues awaiting integration, review or intentional non-closure are not new implementation targets. If your objective requires closure but you disabled it, expect a stop with remaining work, not an endless retry.

### Resolve a parent

```text
/ralph-loop /address-issue /next-issue example/game#120 --max-iterations 5 --max-duration 45m
```

Use a dedicated worktree on the intended branch. The loop checks ownership, dependencies and evidence before each selection. It resolves in-scope design questions and reports the choices and rationale. Each unit addresses one issue. The loop continues past children awaiting integration when other work can proceed, then checks the parent's own requirements.

By default you receive the verified branch for review, not a PR. Add `--pr` to request one consolidated PR after the required branch work passes verification. Neither mode merges. Issues awaiting integration stay open; resume after integration to verify and reconcile them.

With `--pr`, expect a table of parent and child acceptance criteria, expected and observed outcomes, evidence and remaining gaps. The agent makes reversible engineering decisions, uses them across issues and reports material choices for review at sprint end. You do not need to anticipate each design choice or authorize ordinary fictional offline test fixtures. A draft recommendation alone does not impose a new approval step. Binding restrictions still apply; the agent cannot mark an unperformed check as passed.

Review the consolidated report for each issue's result, verification artifacts, delivery links, unresolved work and resume condition. See the [worked parent example](./examples/issue-delivery.md).

### Reuse the loop for other tasks

```text
/ralph-loop /simplify-code Target: src\reports --max-iterations 3
Verify each change with report tests. Keep edits local.
```

```text
/ralph-loop /map-feature refresh --max-iterations 3
Inspect synchronization and run history. Correct one supported drift item
per unit. Stop when both areas agree with source or require a decision.
```

```text
/ralph-loop Check the staging worker health report. Draft a response for
each distinct failure. Do not send, restart or change anything. Stop when
all observed failures have drafts or the report is healthy. --max-duration 5m
```

Define one verifiable result per unit. A repeated search or unchanged alert is not progress. See [simplification](./examples/code-simplification.md) and [status checks](./examples/status-check.md).

## Consult a specialist

Add `/consult-agent` to the same prompt as the task. By default, the agent asks for advice only when focused investigation leaves no reliable technical next step. The original agent still owns the work and must verify the result.

```text
/address-issue example/game#124
/consult-agent astra 6.3 code-planner
```

For a standalone second opinion without implementation, use `now`:

```text
/consult-agent --model "astra 6.3" --agent System-Architect --when now
--focus "Can we queue notifications while keeping stock reservations synchronous?"
```

For a parent issue, require advice before choosing each unit's approach:

```text
/ralph-loop /address-issue /next-issue example/game#120 --max-iterations 5
/consult-agent astra 6.3 code-planner --when always --required --max-total-consults 5
```

For a specific risk, describe the condition in quotes:

```text
/ralph-loop /simplify-code Target: src\simulation --max-iterations 5
/consult-agent astra 6.3 --when "a refactor could change replay order"
--max-consults 1 --max-total-consults 2
Keep changes local. Verify replay checksums after each refactor.
```

| Option | How to use it |
| --- | --- |
| `[model] [agent]` | Omit either. Defaults: session model and `Code-Planner`. Use `--model` and `--agent` for ambiguous names. |
| `--when` | `blocked` (default), `always` (each unit), `now` (once), `complex` (competing approaches), `failure` (unexplained failure), `risk` (material impact), or a quoted condition |
| `--focus` | Ask a narrower question about the current problem. |
| `--max-consults N` | Limit dispatches per unit, including retries. Default: 1. |
| `--max-total-consults N` | Limit dispatches across the objective. Without it, only per-unit and parent workflow limits apply. |
| `--required` | Pause affected work if triggered advice cannot be obtained. Does not change the trigger. |

Use positive whole numbers for consultation limits. These cap requests, not tokens or charges. With `--resume`, repeat the policy and keep the same checkpoint. Failed and interrupted dispatches still count. A required consultation that exceeds the budget blocks that unit, not independent work.

Model names are examples. Verify delegation and model selection in your host before scheduling. If only the first slash command loads, include this instruction in the loop prompt:

```text
Use the consult-agent skill with Astra 6.3 and Code-Planner only for
technical blockers. Allow one consultation per unit and three overall.
```

If the host cannot honor the requested model or role, expect a report rather than a silent substitution. Optional consultation permits continuing only with an independently supported approach.

## Control the budget

| Option | Default | Use |
| --- | --- | --- |
| `--max-iterations 5` | 10 | Cap work units per invocation |
| `--max-duration 30m` | 60m | Cap elapsed time; use `s`, `m` or `h` |
| `--max-retries 1` | 2 | Limit additional attempts per failed action |
| `--max-no-progress 2` | 2 | Stop after consecutive units without verified progress |
| `--resume` | Off | Require an existing checkpoint; do not bootstrap |

Use positive whole numbers, except retries may be zero. A known blocker stops work immediately when no independent action remains. Limits are ceilings, not targets.

## Continue a parent sprint in a fresh chat

To focus on one child, repeat the parent prompt and add "Continue only the selected child until its actionable criteria are verified." This preserves one parent checkpoint and does not authorize sibling work. Related tests and evidence can form one unit. A partial delivery does not end the run unless you requested one unit or a stop condition applies.

Repeat the same parent delivery prompt in the same worktree and branch. No `--resume` is needed. Repeat `--pr` only if you want PR publication. The loop checks live issues and branch evidence even if the earlier chat left no checkpoint. It reports what it reconstructed and which work remains.

The default private record is `ralph-loop/<parent-number>.json` under the directory returned by `git rev-parse --absolute-git-dir`. It stays local to that worktree, not in commits or PRs. Each unit updates decisions, checks, delivery and remaining work. A missing record cannot recover unrecorded conversations or historical counters. Conflicting state stops recovery rather than being overwritten.

If a chat ended during technical review, leave the worktree intact. The next run checks ownership and the complete diff against the interrupted unit. It resumes missing checks or independent review, not a new implementation. An unexplained edit or competing writer still stops mutation.

If a checkpoint write interrupts delivery, repeat the same prompt once the previous run has exited. The loop checks the reviewed patch and existing receipts, then verifies a fresh save before continuing. It retries recoverable saves, not commits, pushes or comments. If storage still fails, use the reported operation, error code and read-back result to diagnose it. Do not delete the checkpoint.

## Schedule fresh sessions

The skill does not install a scheduler. Use a runner that can open the correct worktree, pass the prompt, enforce a timeout, persist state and read the final result. Verify these capabilities before unattended use.

1. Choose one repository, dedicated worktree, branch, integration target and objective. Confirm a clean initial start or reconcile interrupted work, permitted actions, GitHub access and required validation tools. Do not share the checkout with another writer.
2. Configure the runner to exclude overlapping jobs for the same worktree and objective, including across retries. Set a hard timeout and a finite overall cap such as 10 units and 12 launches. Keep the checkpoint in private runner storage outside tracked files.
3. Run the first invocation manually. Supply the resolved worktree and checkpoint location through the runner. Do not use `--resume` on a missing record.

```text
/ralph-loop /address-issue /next-issue example/game#120 --max-iterations 1 --max-duration 25m
Use the current dedicated inventory worktree, branch inventory, integration target main.
Use the runner-provided durable checkpoint named inventory. Limit the whole job
to 10 units and 12 launches. Never open a PR or merge.
```

4. Verify the checkpoint and final JSON result. For each subsequent authorized invocation, send the **same prompt** with `--resume`. Keep the target, directives and overall limits unchanged. A checkpoint records facts, not permission.
5. Parse the final JSON object, not intermediate reports. Confirm its checkpoint, objective and counters match runner state. Apply the following policy, releasing the execution lock on exit:

| Status | Runner action |
| --- | --- |
| `COMPLETE` | End the job successfully. |
| `LIMIT_REACHED` | Start another bounded session only if work remains, state is consistent, progress is verified and overall budget remains. Otherwise pause. |
| `BLOCKED` or `AWAITING_APPROVAL` | Pause until the prerequisite or decision changes. |
| `NO_PROGRESS`, `FAILED` or `INDETERMINATE` | Stop and investigate before resuming. |
| Missing or invalid result, timeout or interrupted write | Stop automatic retries. Reconcile pending effects before another launch. |

Use runner-managed atomic checkpoint updates or a supported atomic file replacement. Save the current unit and intended action before external effects; record verified results afterward. Keep the previous valid record recoverable. Do not persist credentials, raw private logs or unrelated content. See the [example checkpoint and runner response](./examples/issue-delivery.md).

If a run was interrupted, inspect the worktree, remote commits, PRs, issue comments and evidence before replaying anything. Do not reset the worktree, overwrite an unknown checkpoint or repeat an uncertain publication. Resolve mismatches with the owner first.
