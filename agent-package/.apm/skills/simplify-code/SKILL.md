---
name: simplify-code
description: "Simplify existing code with one focused, behavior-preserving refactor. Use when asked to reduce nesting, remove redundant logic or indirection, or find a concrete maintainability improvement with or without a specified target."
argument-hint: "[Target: <path or symbol>]"
---

# Simplify Code

Make one focused refactor that gives maintainers less to keep track of without changing behavior. Use the repository's conventions and existing tools, regardless of language.

## 1. Resolve the target

- Accept `Target: <path or symbol>` or equivalent wording that identifies a file, directory, module, class, function, or other symbol. Resolve the target before editing. If it cannot be found or more than one match is plausible, ask for clarification; do not switch to repository-wide discovery.
- With a target, inspect that area and read callers, tests, and related code as needed. Edit outside the target only when directly necessary to keep callers, tests, or documentation consistent. Explain why each such edit was needed.
- Without a target, use the repository layout and existing tests to guide a bounded scan of a few relevant areas. Ignore generated and vendored code. Compare concrete candidates by maintenance benefit, regression risk, and ability to verify behavior. Pick the highest-value candidate you can justify, not the longest file. Do not turn discovery into a cleanup sweep.

## 2. Decide whether the refactor is worth doing

Identify what a maintainer will no longer have to track, and how the improvement will be visible. Prefer changes that:

- Flatten unnecessary nesting or simplify branching and state transitions.
- Remove logic only after evidence from contracts, control flow, or callers shows that it is unreachable or redundant.
- Reuse an existing helper or consolidate implementations of the same rule that should evolve together. Keep similar-looking code separate when its rules or reasons for changing differ.
- Remove pass-through wrappers, needless conversions, or indirection when that makes the execution path easier to follow.

Reduce code only when it improves clarity. Do not optimize for line count, extract helpers just to shorten a function, or abstract for hypothetical reuse. Skip cosmetic churn and speculative rewrites. A little duplication is better than an abstraction that is harder to understand.

If inspection finds no worthwhile candidate, make no changes and reply with exactly `No refactor targets were found` and nothing else. If missing context, tooling, or a reliable verification path blocks the work, report the blocker instead.

## 3. Refactor and verify

1. Before editing, identify the behavior and contracts at risk and the focused checks that cover them. Preserve public APIs, outputs, side effects, and error behavior. Consider ordering, short-circuiting, or resource lifetime when they affect those contracts. Run the focused checks on the original code when practical to establish a baseline. If there is no reliable way to check a relevant contract, stop and report what is missing.
2. Make the smallest coherent change. Keep bug fixes, features, and redesigns out of scope. If the improvement requires a behavior change, explain it separately instead of making it as part of the refactor.
3. Run the focused checks on the revised code and compare with the baseline when available. Confirm the improvement against the original code, such as one fewer rule to update or a branch that no longer requires tracking a flag. Passing lint or build checks alone does not verify runtime behavior. Do not claim verification for contracts the checks did not exercise or for checks that could not run.
4. Report what changed, why it is simpler, and what verification passed or remains unverified. Explain any necessary edits outside the target.

## Examples

- **Explicit target:** `Target: resolveInvoiceStatus` — Flatten nested status checks into ordered guard clauses only if they preserve precedence and evaluation order. Run the existing status cases before and after.
- **Repository-wide discovery:** `Find one place to simplify.` — Sample a few first-party modules and their tests. Choose a well-tested validation rule duplicated across two callers over an untested state machine if consolidating the rule removes a real maintenance burden at lower risk.
- **No change:** Inspection shows two similar validators enforce different rules, and the other candidates only shorten code. Make no edits and reply `No refactor targets were found`.