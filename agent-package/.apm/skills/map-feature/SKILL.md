---
name: map-feature
description: Initialize, change, review, or refresh a modular repository feature map. Use to document capabilities, shared vocabulary, feature boundaries, and implementation entry points or check them for drift.
---

# Map features

Help readers answer three questions: What does the product do? What do we call it? Where should I start investigating?

## Choose the operation

Use the requested scope and operation. Accept natural language or a mode after `/map-feature`. If write intent is unclear, review without editing.

| Mode | Action |
|---|---|
| `init` | Discover existing capabilities and create the missing index, vocabulary, and area pages. Preserve existing work. |
| `change` | Add, update, rename, or remove the requested entries. Reconcile affected links, terms, and relationships. |
| `review` | Compare the map with repository evidence. Report discrepancies and proposed corrections without editing. |
| `refresh` | Perform the same review, then apply supported corrections within scope. Report unresolved differences. |

Limit edits to the map and its navigation links. Do not change the product to match the map. Confirm file deletions, broad reorganizations, and removal of unrequested coverage before proceeding. A missing search result alone does not establish removal.

## Establish the facts

1. Read repository guidance, documentation indexes, the existing map, and relevant domain definitions. Reuse the established map location rather than creating a competing index.
2. For discovery, start with user and developer interfaces, then trace representative behavior to its implementation. For a targeted change, inspect the affected area and its immediate relationships.
3. Group capabilities by purpose, not by source directory. Map behavior a person or external system can use or depend on, not every class, endpoint, or helper.
4. Check terminology against accepted definitions, public contracts, and usage. Preserve meaningful aliases and distinguish contexts where the same term has different meanings. Ask before settling disputed terminology.
5. Separate current behavior from intent. Cite implementation for what the code supports and execution evidence for observed results. Tests that were not run show expectations, not outcomes. Label documented intent separately and cite its source. If sources conflict, report both; do not silently turn a possible regression into a new rule.

## Write the map

Use a modular layout under `docs/features/` by default. Link the index from the repository README or its existing documentation index. Keep one owner for each fact.

| Page | Content |
|---|---|
| `README.md` | Brief product description, vocabulary link, and a table linking each area to its responsibility and feature names. |
| `vocabulary.md` | Shared canonical terms, concise definitions, and useful distinctions or aliases. Reuse an existing glossary if available. Keep area-only terms local. |
| `<area>.md` | Area responsibility followed by a heading for each feature. Use stable, descriptive filenames. |

For each implemented feature, state its outcome, what it owns, and one or more stable implementation entry points. Link to verified paths relative to the page. Add boundaries, dependencies, invariants, availability limits, or test references only when they help readers make a decision.

Keep proposals in their owning issues or design documents. When a difference matters, use separate **Current behavior** and **Intended behavior** labels. Never list planned capabilities as available. Use a small Mermaid diagram only when it explains relationships better than text.

Adapt the fictional [index](./examples/README.md), [vocabulary](./examples/vocabulary.md), and [area page](./examples/synchronization.md) to the target repository. See [operation examples](./examples/operations.md) for changes and review reports. Copy the structure, not the claims or paths.

## Verify and report

- Check navigation from the repository entry point, relative links, anchors, source references, and consistency between names, definitions, and area pages. Check incoming references after renames or removals.
- Review the result against the requested scope. Run available Markdown and link checks for edits. Distinguish source inspection from executed checks.
- Report the mode, scope, pages changed or reviewed, checks and limits, and unresolved decisions. For each discrepancy, give the map claim, evidence, and recommended or applied correction. State coverage gaps rather than implying a partial review covered the repository.
