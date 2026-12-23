# Operation examples

These examples use fictional SyncBox evidence. Each scenario is independent.

## Initialize

`/map-feature init`

Created the [index](./README.md), [vocabulary](./vocabulary.md), [Synchronization](./synchronization.md), and [Run history](./run-history.md) pages. Linked the index from the project README. Checked the CLI handlers, console view, and page links. Did not run the application. The preview differs from the accepted CLI specification.

## Change

`/map-feature change Add skip reasons to the dry-run entry.`

Confirmed that `src/cli/preview.py` now prints a reason for each skipped file. Replaced the current/intended split with:

> The preview lists each skipped file and explains why it was skipped.

Checked the example output in the CLI contract. Runtime output was not verified.

## Review

`/map-feature review Check synchronization against the current branch.`

No files changed. Reviewed synchronization and its links to run history only.

| Map claim | Evidence | Recommendation |
|---|---|---|
| Preview starts in `src/cli/preview.py`. | The command registration now routes `--dry-run` to `src/cli/plan.py`. | Update the entry point. |
| Preview omits skip reasons. | The formatter emits only paths, but the accepted CLI contract requires reasons. | Keep the distinction. Confirm whether the implementation or contract should change. |

## Refresh

`/map-feature refresh Synchronization only.`

Updated the preview entry point to `src/cli/plan.py`. Verified the path and command registration. Kept the unresolved skip-reason discrepancy visible. No runtime checks performed.
