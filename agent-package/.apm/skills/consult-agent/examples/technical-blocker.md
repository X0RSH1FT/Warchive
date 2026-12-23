# Technical blocker: replay divergence

```text
/address-issue example/game#124 --no-commit --no-comment --no-artifacts
/consult-agent astra 6.3 code-planner
```

The implementer investigates first. Resetting the seed does not fix the divergence. With no reliable next step, the implementer sends this brief to the caller:

> **Question:** How can we isolate the first replay mismatch without changing the save format or tick rate?
>
> **Evidence:** `AC-01` requires identical checksums. Two runs of the same input agree through tick 486. At tick 487, `Simulation.process_tick` removes two entities. Processing order is a hypothesis, not an observation.
>
> **Request:** Recommend one diagnostic, a conditional fix and a regression check. Analysis only.

**Recommended:** Trace entity IDs before removal in both runs. If iteration order differs, queue removals in stable ID order. Check that the change preserves same-tick scoring.

**Caller report:** Adopted after the traces showed reversed removal order. The replay and scoring tests passed. Changes remain local. One consultation used.
