# Preview a synchronization

Use a preview to inspect proposed changes without writing to the destination. You need SyncBox and read access to both folders.

1. Compare the source with the backup:

   ```text
   syncbox preview photos backup
   ```

2. Check the proposed operations. For example, if only `lake.jpg` is missing from the backup, expect:

   ```text
   ADD lake.jpg
   ```

3. Confirm that `backup` is unchanged. If the plan lists unexpected files, check the folder order before applying any changes.

## Why a preview does not create a run

The preview ends at the plan. Only applying a plan starts a run.

```mermaid
flowchart LR
    A[Compare folders] --> B[Build plan]
    B --> C{Mode}
    C -->|Preview| D[Display plan]
    C -->|Apply| E[Start run]
```

For machine-readable output, see [Preview options](./options.md).
