# Autonomous escalation: one budget across sessions

```text
/ralph-loop /address-issue /next-issue example/game#120 --max-iterations 1
/consult-agent astra 6.3 code-planner --when "a fix changes the save format"
--max-consults 1 --max-total-consults 2 --required
Use the runner's inventory checkpoint. Limit the job to five units and six launches.
```

1. `example/game#124` changes only icon spacing. The trigger does not apply. No consultation is needed.
2. On `--resume`, `example/game#126` needs a save migration. Record the dispatch before requesting advice. The planner recommends a versioned reader. The caller verifies old and new fixtures.
3. A later session finds `example/game#128` needs the same migration decision. Reuse the verified guidance if it covers the question. If a different format introduces a new question, one dispatch remains.

Example checkpoint fragment after the second unit:

```json
{
  "consultation": {
    "requestedModel": "astra 6.3",
    "agent": "Code-Planner",
    "when": "a fix changes the save format",
    "required": true,
    "maxPerUnit": 1,
    "maxTotal": 2,
    "usedTotal": 1,
    "usedByUnit": {"example/game#126": 1},
    "decision": "Use a versioned reader; old and new fixtures passed."
  }
}
```

If the requested model is unavailable when new advice is required, pause that unit. If no independent work remains, return `BLOCKED` with the unresolved question. Do not reset counters or substitute a model.
