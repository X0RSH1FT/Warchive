# Architecture decision: advice only

```text
/consult-agent --model "astra 6.3" --agent System-Architect --when now
--focus "Should inventory reservations move to an asynchronous queue?"
Current callers require an immediate stock decision. Preserve the public API.
```

**Recommended:** Keep the reservation synchronous. Queue notifications after the reservation commits. A queued reservation would require a pending state that callers cannot represent.

**Risk:** A notification may be delivered twice. Confirm whether consumers can deduplicate by reservation ID.

**Proposed checks, not run:** Race two requests for the last item. Expect one success and one rejection. Replay the notification and verify one downstream effect.

Stop here. The request does not authorize implementation.
