# Selection example

`/next-issue example/game#120`

**SELECTED - example/game#124: Stack compatible items**

Scope: inventory parent `example/game#120` and descendants. All relationship pages inspected. Worktree `inventory` at `a1b2c3d` is clean. No conflicting owner or PR found.

Implement stacking for matching item instances. Do not change equipment or transfer rules. `Inventory.add` currently allocates a new slot for every instance.

| Requirement on #124 | Acceptance | Expected evidence |
| --- | --- | --- |
| REQ-01: Fill compatible stacks first | AC-01: Adding 3 to a stack of 6 with a limit of 10 produces 9 in one slot | Focused test and inventory snapshot |
| REQ-02: Respect capacity | AC-02: Adding 3 to 9 produces stacks of 10 and 2 | Before/after slot trace |

**Why this issue:** Required item definitions and slots are resolved. At equal priority, stacking unblocks two descendants; the independent icon change unblocks none. Equipment still needs a design decision.

**Next:** Only if delivery is requested, use this evidence for `example/game#124` unless ownership or the revision changes. No issue was assigned or modified.
