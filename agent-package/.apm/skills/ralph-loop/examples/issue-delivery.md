# Issue delivery: one unit per session

Fictional request in an exclusively owned worktree:

```text
/ralph-loop /address-issue /next-issue example/game#120 --max-iterations 1 --max-duration 25m
Use the runner's inventory checkpoint and stop after 10 total units across sessions.
```

## First invocation

**LIMIT_REACHED - 1 of 1 unit.** The selected issue `example/game#124` required stacking without overflow. Tests for capacity and overflow passed on the integration revision. The published acceptance report covers both criteria. Closure was confirmed. Another independent child is ready.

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
  "confirmedEffects": ["example/game#124 closed"],
  "remaining": ["example/game#126", "example/game#128"],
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

Suppose transfer now awaits integration and equipment needs a design decision. No independent work remains. Return the blockers without editing the parent or spending another iteration.

```json
{"status":"BLOCKED","iterations":0,"progress":false,"remaining":true,"nextAction":"Confirm transfer integration and clarify slot ownership","checkpoint":"inventory"}
```

After both children resolve, evaluate parent-only acceptance and reporting. Select the parent for reconciliation if needed. Return `COMPLETE` only after verifying all required outcomes, not merely counting closed children.
