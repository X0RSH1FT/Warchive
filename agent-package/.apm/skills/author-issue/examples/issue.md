# Example issue: Preview synchronization changes

> Fictional example. The maintainer confirmed that skipped entries must include a reason. Use the title below in GitHub's title field; the body starts at Description.

Title: Add a dry-run mode to the synchronization CLI

## Description

Synchronization writes files immediately. Let users preview changes and understand skipped files before modifying the target directory. Keep normal synchronization unchanged.

## Requirements

- `REQ-01`: `--dry-run` must list planned creates and updates.
- `REQ-02`: A dry run must preserve target paths and file contents.
- `REQ-03`: Each skipped entry must identify the file and explain why it was skipped.

## Acceptance criteria

Use a fixture with three source files: `new.txt` is absent from the target, `edit.txt` differs, and `same.txt` is identical.

- [ ] `AC-01` (`REQ-01`): Running `sync-tool --dry-run src dst` reports exactly one create for `new.txt` and one update for `edit.txt`.
  - Verification: Runtime CLI test against the fixture.
  - Required evidence: Transcript showing the command, operations and exit code.
- [ ] `AC-02` (`REQ-02`): After the dry run, the target has the same paths and file bytes as before.
  - Verification: Compare recursive snapshots of the target before and after the command.
  - Required evidence: Both snapshots and a comparison showing no differences.
- [ ] `AC-03` (`REQ-03`): The preview identifies `same.txt` as skipped because its contents match.
  - Verification: Check the skipped entry in the same run.
  - Required evidence: The skip line in the `AC-01` transcript.
