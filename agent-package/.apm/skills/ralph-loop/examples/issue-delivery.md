# Issue delivery: one unit per session

Fictional request in an exclusively owned worktree:

```text
/ralph-loop /address-issue /next-issue example/game#120 --max-iterations 1 --max-duration 25m
Use the runner's inventory checkpoint and stop after 10 total units across sessions.
```

## First invocation

**LIMIT_REACHED - 1 of 1 unit.** The selected issue `example/game#124` required stacking without overflow. Tests for capacity and overflow passed on the pushed `inventory` revision. The report records the decision to reuse the existing capacity check so both entry points enforce the same limit. The issue stays open pending integration. Another child is ready; only the iteration limit prevents continuing now.

Example durable record after the run (abbreviated evidence):

```json
{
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
