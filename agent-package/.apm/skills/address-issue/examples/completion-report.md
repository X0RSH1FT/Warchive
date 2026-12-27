# Example reports: Preview synchronization changes

> Fictional examples, not execution evidence. Use actual revision, artifact and delivery references in live reports.

## Issue comment

### Summary

**Implementation complete.** Verification: all three criteria passed. Delivery: pushed for maintainer review; issue open pending integration.

Users can now preview synchronization without changing target files. The preview lists planned operations (`REQ-01`), preserves the target (`REQ-02`) and explains skipped files (`REQ-03`).

### Changes

Revision `d4e5f6a` separates planning from writing in `sync.py`. The CLI prints the plan instead of applying it in dry-run mode. The integration test checks the plan, skip reason and target contents.

### Verification

| Requirement | Criterion | Method | Expected vs. observed | Status | Evidence |
| --- | --- | --- | --- | --- | --- |
| `REQ-01` | `AC-01` | Runtime | Expected one create and one update. Both paths and actions matched. | Passed | Transcript |
| `REQ-02` | `AC-02` | Runtime | Expected no path or byte changes. Found none. | Passed | Snapshots and diff |
| `REQ-03` | `AC-03` | Runtime | Expected a skip reason for `same.txt`. Output identified matching contents. | Passed | Transcript, SKIP line |

The source contained `new.txt` (absent from the target), `edit.txt` (different) and `same.txt` (identical). The test captured this run:

```text
$ sync-tool --dry-run src dst
CREATE new.txt
UPDATE edit.txt
SKIP   same.txt: identical contents
Exit code: 0
```

The test compared all relative paths and file bytes under `dst`. These are the complete snapshots for this fixture; file contents are hexadecimal.

| Path | Before | After |
| --- | --- | --- |
| `edit.txt` | `6f6c64` | `6f6c64` |
| `same.txt` | `6f6b` | `6f6b` |

Diff: 0 added, 0 removed, 0 modified. The comparison covers paths and contents, not timestamps or permissions.

## Delivery details for the user

Append these details to the same findings after confirming delivery:

- Completed: `acme/tools#42` closed after integration and required CI checks passed.
- Commit: `d4e5f6a` - Add synchronization preview and skip reasons.
- Push: `origin/preview-sync` confirmed at `d4e5f6a`. No PR requested. Verified later integration by the maintainer before closure.
- References: `<remote commit URL>`, `<CI run URL>`, `<issue comment URL>`.

## Alternative: Missing verification

**Implementation complete.** Verification: `AC-02` not verified. Delivery: local, uncommitted; issue open.

Keep the summary limited to demonstrated behavior. Report `AC-01` and `AC-03` as passed from the transcript. Replace the `AC-02` row and omit the unavailable comparison:

| Requirement | Criterion | Method | Expected vs. observed | Status | Evidence |
| --- | --- | --- | --- | --- | --- |
| `REQ-02` | `AC-02` | Runtime | Expected identical paths and bytes. The test did not capture the initial snapshot. | Not verified | Only the final snapshot is available. |

Remaining work: Restore the fixture and rerun with both snapshots. The transcript alone cannot establish that the target stayed unchanged. Changes remain local and uncommitted; `acme/tools#42` remains open.

## Alternative: Missing functionality

**Implementation partial.** `REQ-03` still needs skip explanations. Verification: `AC-03` failed because the output omitted the reason. Delivery: local, uncommitted. Add the explanation and rerun the affected checks.
