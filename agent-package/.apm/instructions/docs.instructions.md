---
name: "Documentation Writing Guidance"
description: "Markdown authoring guidance for docs under docs/. Use when editing durable docs, exploratory notes, sprint planning notes, or checklists."
applyTo: "docs/**/*.md"
---

# Documentation Writing Guidance

Use these rules when editing Markdown files under `docs/`.

## Ownership By Directory

- Follow the repository's existing layout. Give each topic one owning page. Use folder READMEs for local navigation, not copies of the product overview.
- `docs/features/` holds the product feature map. Its `README.md` links to the shared vocabulary and one page per feature area. Keep detailed contracts, architecture, and plans in their owning documents.
- `docs/knowledge/` owns durable general references; `docs/research/` owns exploratory reviews, comparisons, and design notes.
- Portable references required by multiple installed agents belong in the packaged `warchive-agent-knowledge` skill, not duplicated in `docs/`. Skill-specific assets stay with their owning skill.
- Keep `README.md` as the user-facing overview; do not duplicate that role inside `docs/`.

## Authoring Rules

- Write source-anchored prose.
- State the audience and scope early when a page is durable reference material.
- Verify commands, paths, config keys, and symbol names against the current repository state.
- Prefer scannable structure: short lead summaries, tables for shared fields, and lists for independent items.
- Avoid unsupported claims, stale quantitative counts, and `TODO` or `TBD` in published documentation.

## Cross-Document Consistency

- Reconcile links when a document moves or ownership changes.
- Flag stale references in agent instructions when documentation ownership changes. Update them only when authorized and in scope.

## Validation

- Use the cheapest available proof for documentation claims: nearby source reads, targeted search, or a focused command.
- Check diagnostics on touched Markdown files before concluding.

## Feature maps

- Group features by capability, not source layout. Describe each outcome, responsibility, and verified implementation entry point. Link related areas when a boundary matters.
- Define shared terms in `vocabulary.md` or link the established glossary. Keep area-specific terms on the owning page.
- Separate current behavior from documented intent. Cite the source of any discrepancy and keep planned work out of the current capability list.
- Keep the index reachable from the repository README. Reconcile affected entries, terminology, and links without rewriting unrelated areas.

## Checklist - Hygiene Rules

Apply these rules to active checklist.

- Keep active checklist documents single-purpose: unresolved work only.
- Capture details at the bottom if a checklist item was closed (`done` or `cancelled`).
- Do not add any planning or other extraneous notes.
- Maintain this fixed structure:
	1. Objective
	2. Active items
	3. Validation guidance
	4. Completion notes (Optional)
- Allowed item statuses are `open`, `in progress`, `blocked`, `cancelled`, and `done`.
- Remove `done` items from the active unresolved section during refresh.
- Use narrow context scans: inspect only enough content to classify each item as unresolved, completed, or stale.
- Follow this deterministic cleanup order:
	1. Classify checklist item state
	2. Remove stale, completed and/or extraneous content
	3. Normalize sections
	4. Validate
	5. Summarize changes
