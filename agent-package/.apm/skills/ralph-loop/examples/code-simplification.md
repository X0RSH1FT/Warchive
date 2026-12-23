# Simplify a bounded module

```text
/ralph-loop /simplify-code Target: src\reports --max-iterations 3
One behavior-preserving simplification per unit. Verify with the report tests.
Keep changes local. Stop when the inspected module has no worthwhile candidates.
```

Fictional result:

| Unit | Change | Proof |
| --- | --- | --- |
| 1 | Replaced nested empty-input handling with a guard | Empty and populated CSV snapshots matched the baseline |
| 2 | Removed duplicate format selection | Both supported layouts passed the same fixtures |

The final inspection returned `No refactor targets were found`. Treat that response as exhaustion only for the inspected scope. A missing test environment is a blocker, not exhaustion. Do not create another change to fill the budget.

```json
{"status":"COMPLETE","iterations":2,"progress":true,"remaining":false,"nextAction":"Review local changes","checkpoint":null}
```
