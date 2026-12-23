---
name: doc-update
description: "Initialize, change, review, refresh or reorganize repository documentation. Use for concise, source-backed guides, references, diagrams, navigation and migration from monolithic or scattered docs."
argument-hint: "[init | change | review | refresh | conform] [topic, path or audience]"
---

# Maintain repository documentation

Help readers find an answer, complete a task or understand a decision. Give each topic one authoritative page. Link to it instead of repeating its contents.

## Choose the operation

Accept a mode or natural language. If write intent is unclear, review without editing. Limit work to the requested audience, topic and paths.

| Mode | Action |
| --- | --- |
| `init` | Discover existing material. Add missing entry points and useful first pages for the requested scope. |
| `change` | Add or revise the requested topic, examples, assets and affected navigation. |
| `review` | Report factual drift, gaps, duplication, readability and navigation problems. Do not edit. |
| `refresh` | Review and apply evidence-backed corrections. Preserve unresolved differences and unrelated content. |
| `conform` | Map scattered or oversized documents to the layout below. Migrate approved groups and verify each before continuing. |

## Find the source

1. Check repository instructions, the root README, local indexes and any documentation build or publishing rules. Identify the reader, question and expected result.
2. Trace the topic to maintained sources: public interfaces, configuration, implementation, tests, accepted decisions and release boundaries. Reuse established terminology and the feature map when present.
3. Distinguish what source implements, what execution demonstrated and what a specification requires. Cite both sides of a disagreement. Do not turn an unexecuted test into a result or an intended feature into current behavior.

## Organize by reader need

Keep the root README short: purpose, first successful use and a link to `docs/README.md`. Make the docs index a set of reader tasks, not another product overview. Use this default layout only where content warrants it:

| Location under `docs/` | Owns |
| --- | --- |
| `guides/` | Getting started and task-based procedures |
| `reference/` | Commands, configuration, APIs and contracts |
| `architecture/` | System boundaries, data flows and design decisions |
| `operations/` | Deployment, diagnosis, recovery and runbooks |
| `features/` | Capability index, shared vocabulary and one page per feature area |

Respect required site layouts, existing glossaries and specialized collections such as knowledge or research. Map equivalent sections to their existing owners. Do not create empty folders or parallel documentation trees.

Use a folder README or the site's equivalent as the local index. Choose stable, descriptive filenames. Split a page when readers need different prerequisites, outcomes or maintenance owners. Keep one procedure with its warnings and success check. Avoid both monoliths and pages that contain only a sentence and a link.

## Write and illustrate

- Lead with the answer or outcome. Use descriptive headings, active verbs, short paragraphs and consistent terms. Remove throat-clearing, repeated summaries, decorative emphasis and stale counts.
- Number ordered steps. Put prerequisites first and warnings before the affected action. Show a realistic input, expected result and how to recognize failure. Add recovery where a failed action changes state.
- Use bullets for independent items, tables for comparable values and labeled code fences for commands or output. Separate commands from output. Use safe placeholders, never real secrets or private data.
- Use Mermaid for decisions, sequences and dependencies; screenshots for visible state; annotated images for spatial relationships; charts for measured comparisons. Add a visual when it answers a question better than prose, not to fill space.
- Keep each visual near its explanation. State the takeaway in text. Give images meaningful alt text, use relative links and store owned assets beside the topic or in its local assets folder. Crop and redact captures. Identify relevant version, conditions and units. Label illustrative examples and proposed flows; never invent runtime evidence.

## Conform an existing repository

1. Inventory the affected pages, headings, assets, inbound links, published URLs, generated sources and navigation configuration. Classify each as keep, split, move, merge or retire. Identify unique content before consolidating.
2. Show an old-to-new map with the reason, affected references and compatibility plan. Confirm broad moves, deletions, ownership changes or broken public links before acting unless the user already approved that exact plan. If approval is unavailable, return the proposal and stop before those changes.
3. Migrate one coherent topic at a time. Preserve unique guidance, version notes and attribution. Update indexes, relative links, anchors, assets and authorized site navigation together. Preserve published routes with supported redirects or short forwarding pages where needed.
4. Check the new path from the reader's entry point before retiring an approved original. Edit generated documentation at its source. Report unsupported moves, external references and required changes outside scope rather than silently dropping them.

## Verify and report

Check navigation both ways, exact path case, anchors, image targets and incoming links to old names. Compare commands, options, defaults and examples with their sources. Use available Markdown, link, diagram and site checks. Inspect rendered visuals when possible. Do not run consequential examples merely to document them.

Report mode, scope, pages changed or inspected, evidence, unrun checks and open decisions. For review, give each finding's location, reader impact and proposed fix. Do not change product behavior to match documentation.

Adapt the fictional [documentation index](./examples/README.md), [guide](./examples/preview.md), [reference](./examples/options.md) and [migration walkthrough](./examples/migration.md). Copy the structure, not the claims.