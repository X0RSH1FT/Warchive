---
name: conservative-token-usage
description: "Use when the user asks to minimize token use or adds this modifier to another task. Reduce redundant reads, handoffs and output without weakening verification."
argument-hint: "[task or additional constraints]"
---

# Minimize token use

Apply to the accompanying task, including its handoffs and iterations. Do not start work, change models or alter permissions just because this modifier is present.

- Reuse current facts. Refresh only changed, disputed or time-sensitive evidence. Start with the owning source and a targeted search; widen only to resolve a specific gap.
- Request relevant ranges, matching lines and focused check results instead of whole files, logs or diffs. Inspect surrounding context when it affects correctness.
- Group related work. Avoid repeated plans, speculative alternatives and redundant delegation. Give each required specialist a self-contained brief with the decision, constraints, evidence anchors and requested result, not the transcript.
- Keep one compact checkpoint. Carry forward decisions, unresolved items and evidence references. Report changes since the previous iteration rather than retelling it.
- Lead with the result. Include decisive evidence, limits and the next required action. Skip routine narration and repeated summaries. Stop when the requested outcome is verified or blocked.

Save tokens on repetition, not on correctness. Preserve required checks, review, approvals, artifacts, output formats and requested detail. Never claim measured savings without usage data.

```text
/address-issue example/game#124
/conservative-token-usage
```

Example report excerpt: "Fixed stack overflow. Capacity and overflow tests passed. Integration is pending." Keep the task's required evidence and delivery fields.