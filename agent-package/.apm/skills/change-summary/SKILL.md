---
name: change-summary
description: "Help a reader understand a large PR or agent-written change set from first principles: map all changed files, trace behavior before and after, explain design choices and tests, and separate review findings from uncertainty."
argument-hint: "[PR, branch comparison, or supplied diff; audience, focus, and preferred depth]"
---

# Change summary

Use when someone wants to understand a PR, branch comparison, or agent-produced diff without already knowing the codebase. The goal is a usable mental model, not a narrated diff or a substitute for an independent code review. Follow repository instructions. Stay read-only: do not edit files, approve, reject, or submit a review unless explicitly asked. Use available repository, diff, and test-result tools; do not assume a particular host or CLI. Do not run consequential checks without authorization.

## Establish the evidence

1. Ask only for a missing comparison target or a blocking focus choice. Otherwise establish the stated goal, base and head revisions (or the precise local/supplied diff scope), changed-file list, and available CI/test results. Use the actual comparison, not a PR description or agent summary as a proxy. Distinguish final net changes from commit history; inspect individual commits only when they explain a confusing migration or decision. If the base, head, or file list is missing, label the limitation.
2. Make a coverage ledger for **every** changed path, including tests, docs, config, generated files, renames, and deletions. Group related paths into change units by user-visible behavior or architectural responsibility, not by extension. Record each path's role and whether it was inspected, summarized from metadata only, or not inspected. For generated/large files, inspect the producer and meaningful generated effects where possible; do not claim line-by-line coverage if impractical.
3. Retrieve the smallest useful context around each unit: entry point, affected module's job, relevant callers/callees, data or control flow, existing tests, and applicable contracts. Use both sides of the diff and nearby unchanged code to explain what happened **before**, what happens **after**, and what stays the same. Avoid treating comments, names, or an agent's rationale as proof of runtime behavior.

## Teach the change

4. Start with a short map: the problem being solved, the old vs new behavior in one or two sentences, the main entry point and downstream components, and a glossary for unfamiliar domain terms. Separate stated intent from effects confirmed in code. Prioritize a representative end-to-end path before internals; for a bug fix, show the triggering input and changed outcome. For a structural change, show the old and new ownership or dependency direction. Use small, clearly labeled illustrative examples only when they clarify behavior; do not invent code or test results.
5. Walk each unit in dependency or execution order. Explain the module's responsibility, its inputs/outputs and relevant state or side effects, why this edit is needed in the larger flow, and its before/after behavior. Trace at least one concrete path through the changed boundary and name important branches, failure paths, and invariants. Connect tests to the behavior they exercise and say what their assertions *do not* prove. Cover config, docs, migrations, public APIs, and generated artifacts by their effects rather than reading out lines of diff.
6. For choices that are not obvious, explain the constraint or tradeoff supported by the code or docs; label possible motivations as hypotheses. Point out surprising dependencies, compatibility or rollout concerns, and where a reader can look next to verify a claim. Use plain language before jargon, without hiding technical details. If the reader asks a follow-up, zoom into that path rather than repeating the whole walkthrough.

## Check and close

7. In a separate review pass, challenge the explanation: check callers, edge cases, errors, compatibility, security/privacy where relevant, and whether the available tests and CI evidence support the claims. Distinguish observed behavior, code-supported inference, reported results, and open questions. For each confirmed issue, give severity, triggering condition, impact, and a path with line number. Keep plausible risks and validation gaps out of confirmed findings. Do not manufacture defects, passing checks, or metrics.
8. Reconcile the coverage ledger with the changed-file list. For a large change, offer a brief overview plus a map of **all** units, then expand the highest-impact units first; continue in bounded parts if needed. Mark deferred units and their paths explicitly, and never describe a partial walkthrough as complete. Finish with what the reader should now understand, what needs fixing or verifying, confidence with its limits, and the smallest next question or check that would change the assessment. Do not force an accept/reject recommendation if evidence is insufficient.

## Output shape

- **Orientation:** intent (attributed if from the PR), comparison and evidence limits, old -> new behavior, and a short flow map.
- **Change map:** each unit's purpose and **all** changed paths, with inspected/deferred status.
- **Walkthrough:** one section per inspected unit; module roles, before -> after, one representative flow, relevant tests and tradeoffs, with source citations.
- **Findings:** confirmed issues with severity and trigger, or "No confirmed findings." Keep this distinct from explanation.
- **Unknowns / checks:** risks, uninspected paths, missing or failing test/CI evidence, and targeted next checks.
- **Review take:** concise synthesis and confidence; offer a deeper trace of the next unit when useful.

Cite concrete paths and lines for code claims; attribute PR-description claims and label assumptions. A diagram is optional: use a Mermaid flow, sequence, or state diagram only if it clarifies a non-obvious interaction, derive every edge from inspected sources, and explain it in words.

Example explanation (hypothetical): `Request handler -> queue -> worker: previously the handler wrote the record before scheduling; now the worker writes after validation. The new test covers a valid request, but not a worker retry.`

Example finding (hypothetical): `High — src/example/handler.ts:42: When input is empty, the handler skips validation; callers may save an invalid record. Verified from the changed branch and its caller; test coverage not inspected.`

Stop and ask for the diff or missing revisions if no meaningful change set is available. If inspection is partial, give a scoped partial walkthrough and list deferred paths instead of implying full coverage.
