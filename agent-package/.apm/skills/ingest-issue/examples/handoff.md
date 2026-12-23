# Example handoff: Preview synchronization changes

> Fictional issue and repository observations. No checks were run during discovery.

- Issue: `acme/tools#42`, open, updated 2026-12-10.
- Description: Synchronization writes files immediately. Users need to preview operations without changing the target directory.
- Readiness: Needs refinement. The maintainer requires a list of skipped files but has not confirmed whether each entry must explain why.
- Scope: CLI preview only. No change to normal synchronization. No sub-issues or blockers found in the issue relationships.

## Requirements and acceptance criteria

The issue has no IDs. These labels are temporary.

| Owner | Requirement | Acceptance criterion | Source |
| --- | --- | --- | --- |
| `acme/tools#42` | `REQ-01`: Support `--dry-run`. | `AC-01`: List planned creates and updates without applying them. | Issue body |
| `acme/tools#42` | `REQ-02`: Preserve the target directory. | `AC-02`: Paths and file contents remain identical. | Issue body |
| `acme/tools#42` | `REQ-03`: List skipped files. | Missing: required details per entry. | Maintainer comment, Dec 10 |

At revision `a1b2c3d`, `sync.py` writes each file as it discovers changes. `test_sync.py` has a temporary-directory fixture for normal synchronization, but no preview test.

## Verification opportunities

No artifacts or approvals are specified. These runtime checks are proposals.

| Criterion | Proposed evidence | Gap |
| --- | --- | --- |
| `AC-01` | Compare a CLI transcript with the fixture's expected operations. | No preview transcript. |
| `AC-02` | Compare directory trees and file bytes before and after execution. | Existing tests check final output only. |
| `REQ-03` | Capture output for an unchanged file. | Expected fields are unresolved. |

## Open questions

- Blocking: Must each skipped entry include the reason, or is the path sufficient?
- Non-blocking: Output order is unspecified. Compare entries without assuming an order.
