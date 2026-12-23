# Check and respond to status

```text
/ralph-loop Inspect the staging worker's authorized health report.
For each new failure, identify the affected queue and draft one response.
Do not send messages, restart services or change configuration.
Stop when every observed failure has a draft or the report is healthy.
--max-iterations 3 --max-duration 5m
```

Fictional result: two failures referred to the same incident. The agent verified the shared incident ID, prepared one draft and confirmed no other incident was outstanding. Nothing was sent. Completing the drafts does not mean the worker recovered.

```json
{"status":"COMPLETE","iterations":1,"progress":true,"remaining":false,"nextAction":"Review the draft","checkpoint":null}
```

If the objective instead requires restoration and only an unapproved restart remains, return `AWAITING_APPROVAL`. For periodic observation, exit after each bounded check and let the scheduler decide when to sample again.
