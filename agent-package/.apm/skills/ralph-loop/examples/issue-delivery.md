# Issue delivery: one unit per session

Fictional request in an exclusively owned worktree:

```text
/ralph-loop /address-issue /next-issue example/game#120 --max-iterations 1 --max-duration 25m
Use the runner's inventory checkpoint and stop after 10 total units across sessions.
```

## Fresh chat after an older run without a checkpoint

Repeat `/ralph-loop /address-issue /next-issue example/game#120` on `inventory` without `--resume`. The previous report calls stacking open pending integration. Verify its commit is present, inspect the capacity contract and confirm the checks and independent review still apply. Transfer requires an "agreed" capacity rule but names no approval process. Record the verified rule as the working baseline, save the initial checkpoint and select transfer. Do not repeat the stacking commit or comment.

If the parent instead requires explicit owner sign-off, keep transfer pending and select independent work. If the existing checkpoint belongs to another branch, stop without replacing it.

## Interrupted technical review

The first slice of `example/game#124` was pushed. The second started at that commit with a clean tree. The checkpoint records one unstaged test annotation, focused results and `review-pending`, but no fingerprint. After confirming exclusive access, compare the full diff with the recorded test, annotation and base. If they match, select verification of slice two and obtain independent review. The earlier push does not cover this edit. A missing PR is irrelevant.

If the diff also changes an assertion not covered by the record, preserve the edit and identify that hunk. Do not stage it, replace the checkpoint or infer ownership from the file name.

## Save interrupted after review

The review passed for the second slice only. The checkpoint still shows no commit. Verify the patch and actual delivery state, then save the new invocation and outstanding intent. If replacement reports an error:

- The intended record is already on disk and validates: continue without a second write.
- The original is intact and the backup name collided: retry only the save with fresh names within budget.
- A different record appeared or read-back is denied: preserve it, report the precise failure and withhold delivery.

If a commit already exists despite the old checkpoint, verify its contents and record the receipt instead of committing again.

## First scheduled invocation

**LIMIT_REACHED - 1 of 1 unit.** The selected issue `example/game#124` required stacking without overflow. Tests for capacity and overflow passed on the pushed `inventory` revision. The report records the decision to reuse the existing capacity check so both entry points enforce the same limit. The issue stays open pending integration. Another child is ready; only the iteration limit prevents continuing now.

Example durable record after the run (abbreviated evidence):

```json
{
  "version": 1,
  "parent": "example/game#120",
  "objective": "Resolve example/game#120 and required descendants",
  "repository": "example/game",
  "worktree": "inventory",
  "branch": "inventory",
  "integrationTarget": "main",
  "directives": ["no PR without opt-in"],
  "overallUnitLimit": 10,
  "unitsStarted": 1,
  "noProgress": 0,
  "retries": 0,
  "unit": "example/game#124",
  "phase": "verified",
  "revision": "a1b2c3d",
  "evidence": ["inventory-report-124"],
  "issues": {
    "example/game#124": {
      "revision": "a1b2c3d",
      "decision": "Reuse the capacity check to keep both entry points consistent",
      "criteria": [{"id":"REQ-01/AC-01","method":"overflow test","expected":"10 and 2","observed":"10 and 2","status":"passed","evidence":"inventory-report-124"}],
      "nextAction": "Verify integration before closure"
    }
  },
  "confirmedEffects": ["inventory pushed at a1b2c3d", "example/game#124 report posted"],
  "remaining": ["example/game#124 integration", "example/game#126", "example/game#128"],
  "status": "LIMIT_REACHED",
  "nextAction": "Refresh the inventory tree"
}
```

Final runner result:

```json
{"status":"LIMIT_REACHED","iterations":1,"progress":true,"remaining":true,"nextAction":"Refresh the inventory tree","checkpoint":"inventory"}
```

## Resume

Repeat the same request with `--resume`. Recheck the branch, report and issue states. If a previous session stopped after posting a comment but before saving its URL, inspect the issue for that report before attempting publication. Do not post twice.

Transfer needs the verified stacking code, not a merged revision. Select transfer on `inventory` despite the open stacking issue. Continue with equipment in the next bounded invocation. Once all required branch work and parent checks pass, hand off the branch. Even "finish everything" does not authorize a PR or merge.

```json
{"status":"AWAITING_APPROVAL","iterations":1,"progress":true,"remaining":true,"nextAction":"User reviews and integrates inventory; resume to verify integration","checkpoint":"inventory"}
```

After integration, verify the target revision and reconcile children before the parent. Return `COMPLETE` only after verifying all required outcomes, not merely counting closed children.

## Selection before the first unit

The issue requires a field contract and examples. A draft suggests approving synthetic inventory records. If no binding rule requires this, select the contract and fictional offline examples, verify both and report the design choices at sprint end. Do not stop to seek approval of the draft.

If two read-only passes instead establish that adopted policy requires permission to create those records:

- **Contract missing:** Select the contract. Check its fields and constraints against the requirements without generating records. This advances the issue even though it cannot approve data use.
- **Contract already verified and no other work available:** Return `AWAITING_APPROVAL`, zero iterations and zero no-progress units. Ask the authorized owner: "May we create and use fictional inventory records for offline checks only, excluding real data and external calls?" Cite the permission rule and verified contract. Do not generate records while waiting.
