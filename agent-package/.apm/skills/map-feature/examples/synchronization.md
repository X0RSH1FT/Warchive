# Synchronization

Synchronization determines which files need changes and applies them on request.

## Dry-run preview

`sync --dry-run` displays the [plan](./vocabulary.md) without changing target files or creating a run record.

- Current behavior: The preview lists skipped files without a reason.
- Intended behavior: The accepted CLI specification requires a reason for each skipped file. See `docs/contracts/cli.md`, section "Preview output".

Entry point: `src/cli/preview.py` (fictional path).

## Apply changes

`sync` creates missing files and updates changed files. It writes a run record even if an individual operation fails. [Run history](./run-history.md) displays the result.

Entry point: `src/sync/apply.py` (fictional path).
