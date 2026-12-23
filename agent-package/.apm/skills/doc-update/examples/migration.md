# Worked example: split a fictional SyncBox manual

Use one prompt at a time:

```text
/doc-update init Create a documentation index for CLI users.
/doc-update change Explain how to preview a synchronization.
/doc-update review Check the manual against the current CLI.
/doc-update refresh Correct the preview options and examples.
/doc-update conform Split the manual by reader task. Preserve published links.
```

## Review finding

The manual lists JSON as the default. The CLI registration specifies text. A script that expects JSON could fail to parse the output. Document the default and show how to request JSON explicitly. This finding is based on source inspection, not a CLI run.

## Proposed migration

| Current location | Destination | Keep working |
| --- | --- | --- |
| Root README, full tutorial | [Preview guide](./preview.md) | Retain quick start and link to the [index](./README.md) |
| Manual, preview flags | [Options reference](./options.md) | Update help links and preserve the old flags anchor |
| Manual, troubleshooting | Existing operations guide | Keep version-specific recovery notes |

Confirm the split and forwarding plan before moving content. If the site cannot preserve the old anchor, leave the original section in place until the owner accepts a replacement.

## Example handoff

**Partial:** The preview guide and reference are reachable from the index. The old flags anchor still points to the reference. The operations move awaits owner approval. Relative links were checked; site rendering and CLI execution were not tested.
