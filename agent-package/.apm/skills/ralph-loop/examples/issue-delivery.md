# Issue delivery: interactive parent

`/ralph-loop /address-issue /next-issue example/game#120`

An old `run.lock` remains after a closed handoff. Leave it alone. Live inspection shows no competing writer. The user identifies the unfinished stacking fix as theirs to continue; its base and exact diff match. If an assertion has also changed without explanation, preserve it and resolve ownership before touching that work.

The overflow test fails with CI's pinned `uv`. Fix the implementation, not the assertion. Rerun the affected and mandatory checks and review the actual patch, including required independent review. If the pinned environment is unavailable, report the gap instead of claiming a pass.

**Partial #124, REQ-01/AC-01:** With capacity 10, adding 3 to 9 produced the expected 10 and 2 in the overflow test. Checks passed; committed and pushed `a1b2c3d` to `inventory`. Report once, leave open pending integration and continue with transfer. No PR or checkpoint.

## Scheduled alternative: one unit per session

Fictional request in an exclusively owned worktree:

```text
/ralph-loop /address-issue /next-issue example/game#120 --max-iterations 1 --max-duration 25m
Use the runner's inventory checkpoint and stop after 10 total units across sessions.
```

### Durable save interrupted after review

Verify the reviewed patch and actual delivery state, then save the outstanding intent. If replacement reports an error:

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

If adopted policy instead requires permission to create those records:

- **Contract missing:** Select the contract. Check its fields and constraints against the requirements without generating records. This advances the issue even though it cannot approve data use.
- **Contract already verified and no other work available:** Return `AWAITING_APPROVAL`, zero iterations and zero no-progress units. Ask the authorized owner: "May we create and use fictional inventory records for offline checks only, excluding real data and external calls?" Cite the permission rule and verified contract. Do not generate records while waiting.
