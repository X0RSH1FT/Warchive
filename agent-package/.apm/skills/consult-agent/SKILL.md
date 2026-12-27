---
name: consult-agent
description: "Request read-only specialist advice now or conditionally during another task. Use when the user requests consultation or a model-specific second opinion. Default to technical blockers."
argument-hint: "[model] [agent] [--when condition] [--focus question] [--max-consults N] [--max-total-consults N] [--required]"
---

# Consult an agent

Escalate one technical question, not ownership of the task. Apply the policy only to the requested task and its work units. With no parent task, return advice and stop. If there is no current problem or trigger, ask for the missing context rather than dispatching speculatively.

## Set the policy

```text
/consult-agent astra 6.3 code-planner
/consult-agent --model "astra 6.3" --agent Code-Planner --when now --focus "Explain the replay divergence"
```

Treat a trailing recognized agent name as the role (case-insensitive) and the preceding words as one model name. Either is optional. Use named options for ambiguous names. Resolve ambiguous or conflicting inputs before dispatch; never guess a paid model.

| Option | Default | Meaning |
| --- | --- | --- |
| `--model` | Inherit session | Request a specific model only when the user names it |
| `--agent` | `Code-Planner` | Use the requested available specialist in an advisory role |
| `--when` | `blocked` | Use one trigger below |
| `--focus` | Current problem | Narrow the question without expanding scope |
| `--max-consults` | `1` | Maximum dispatches per work unit, including retries |
| `--max-total-consults` | Parent budget only | Cap dispatches across the objective, including resumed sessions |
| `--required` | Off | When triggered, pause affected work until the requested advice is obtained |

Use positive whole numbers for explicit limits. A standalone question or single task is one unit; in a loop use the selected unit's stable identity. Respect all stricter time, cost and execution limits.

## Decide when to consult

| Trigger | Consult when |
| --- | --- |
| `blocked` | Focused investigation leaves no reliable technical next step |
| `always` | Once per actionable unit, after discovery and before choosing the approach |
| `complex` | Interacting constraints or competing solutions create material uncertainty |
| `failure` | An implementation or check fails without an evident cause |
| `risk` | A pending decision could materially affect correctness, compatibility, architecture or data integrity |
| `now` | Immediately, once for the current question, not once per future unit |
| `"custom condition"` | The stated observable condition occurs |

Do not spend a consultation on an obvious fix, missing access or a decision reserved for a human. Advice can clarify alternatives but cannot supply approval. If the trigger has not occurred, continue the parent task without consulting.

## Ask and evaluate

1. Combine related questions. Reuse applicable advice, but do not skip a requested `now` or a new unit's `always` consultation. Within a unit, repeat only with new evidence or a materially different question and remaining budget. Count a matching planned specialist dispatch once, not as an extra stage.
2. Prepare a short brief: objective and question; constraints and acceptance IDs; source anchors; expected versus observed behavior; previous attempts and results. Separate hypotheses from facts. Omit secrets, unrelated history and raw private logs.
3. Use permitted delegation only. If the current role cannot dispatch, return the brief and policy to the caller. Check model and agent availability before dispatch. Never substitute silently or simulate a consultation.
4. Check both budgets and record the attempt against the unit and objective before dispatch. Count failed and interrupted attempts. Request read-only analysis: no edits, publication, further delegation or recursive consultation.
5. Ask for `Recommended`, `Alternatives`, `Inconclusive` or `Blocked`, with supporting facts, decisive tradeoffs, risks, next steps and proposed checks. Compare the advice with current evidence. Adopt, adapt or reject it with a brief reason. Verify any resulting change through the original workflow.

If a requested capability is unavailable, the budget is exhausted or no usable advice returns, report the reason and unresolved question. Return the brief if dispatch was impossible. For a required consultation pause the affected work; otherwise proceed only with a safe, independently supported approach. Never bypass approval or change acceptance criteria.

## Report

For advice alone, return the assessment and proposed checks without implementing. "Consult and finish" continues the active task: the consultant advises, then the original owner decides, implements and verifies within scope. Preserve the caller's report format and distinguish requested from confirmed model use. Advice is neither approval nor verified progress.

See [technical blocker](./examples/technical-blocker.md), [architecture decision](./examples/architecture-decision.md) and [autonomous escalation](./examples/autonomous-escalation.md) for fictional examples.