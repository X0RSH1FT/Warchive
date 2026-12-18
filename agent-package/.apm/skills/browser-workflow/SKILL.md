---
name: browser-workflow
description: Operate and test browser-based workflows across web applications, capturing observable outcomes and safe, reproducible evidence.
---

# Browser-based workflow testing

Use this skill when asked to operate, verify, or test a workflow in a browser-based application. Treat the rendered application and its observed responses as the source of truth: source code and documentation can help explain behavior, but do not use them to claim a UI operation succeeded.

## Set up browser tools

1. Use `tool_search` to find the available browser-control tools and read their current schemas before calling them. Tool definitions may be deferred, and tool arguments must not be guessed.
2. Use the available navigation tool to open the URL supplied by the user. Do not start, restart, or reconfigure services unless explicitly requested.
3. Inspect accessible page content with the available page snapshot/read tool. Use a focused text search when a full snapshot is unnecessary.
4. Interact with visible UI controls using the available click and form-fill tools. Use typing or keypress tools for focused keyboard input, and wait tools when page state changes asynchronously.
5. Capture important states with the available screenshot tool. Use descriptive filenames and preserve screenshots as evidence.
6. When useful, inspect browser console messages and network requests. Report observed browser/network errors separately from errors shown in the application UI.

## Exercise workflows safely

- Follow the user's requested workflow and sequence. Before changing data, identify existing user data and avoid editing or deleting it.
- Clearly mark test-created records, accounts, messages, files, and other artifacts as disposable. Use only artifacts created for the test.
- Before destructive actions, inspect the target's exact identifying details and verify required safeguards have been recorded. Confirm only the disposable target. Never bypass safeguards or use an out-of-band data store to alter application state.
- Keep actions bounded. Do not repeat paid or costly operations merely to test retry behavior. Test retry only after a natural failure and when the application offers it.
- For asynchronous work, record initial status, use the application's refresh/status controls, and wait for a terminal state. Do not resubmit because a task remains running or its response is unclear.
- Verify persisted results by reopening or reloading them in the application. A success toast or an in-memory preview alone does not establish persistence.
- If an API-only workflow is explicitly in scope, use an authorized browser HTTP capability only when the service address is supplied or visibly established. Do not guess service addresses or endpoints. If the required capability is unavailable or unsafe, mark the test as blocked or requiring a suitable API/operational tester; do not infer a pass from the UI.
- Do not restart services, run migrations, alter configuration, or induce outages to test failure/recovery unless separately authorized.

## Browser interaction notes

- Dropdowns may be custom comboboxes rather than native HTML `<select>` elements. A select-option tool only works with native selects. For a custom combobox, open it, inspect the snapshot for its listbox, then choose the exact matching option through the UI.
- A file-upload tool may require an active file chooser. First use the visible upload control to open the chooser, then upload a fixture using its absolute path. Use only test fixtures and remove only the specific fixtures created for the test.
- If a click fails because a label or overlay intercepts input, inspect the latest page state and target the visible label/container rather than forcing the action or bypassing the UI.
- Framework-specific console errors can occur while a page still renders. Record the exact error and URL, then distinguish browser/framework errors from application errors shown to the user.

## Record outcomes

For each requested test or operation, record:

- status where applicable: **Pass**, **Fail**, **Blocked**, or **Not tested**;
- action taken and the expected versus observed result;
- exact visible labels, error text, relevant URL, and relevant task or record identifiers;
- screenshot or other browser evidence.

Do not label unavailable capabilities or safely uninduced states as passed. Summarize reproducible bugs (steps, impact, exact error), usability issues, disposable data left behind, and any non-browser follow-up. Delete only disposable test data when permitted, after recording safeguard results.

## Playwright MCP tool mapping

When Microsoft Playwright MCP tools are available, use `tool_search` to load their current definitions, then prefer these tools for the corresponding actions:

- Navigation: `microsoft-playwright-mcp-browser_navigate`
- Accessible page inspection and focused search: `microsoft-playwright-mcp-browser_snapshot`, `microsoft-playwright-mcp-browser_find`
- Clicks and form entry: `microsoft-playwright-mcp-browser_click`, `microsoft-playwright-mcp-browser_fill_form`
- Keyboard input and asynchronous waits: `microsoft-playwright-mcp-browser_type`, `microsoft-playwright-mcp-browser_press_key`, `microsoft-playwright-mcp-browser_wait_for`
- Screenshots: `microsoft-playwright-mcp-browser_take_screenshot`
- Uploads and dialogs: `microsoft-playwright-mcp-browser_file_upload`, `microsoft-playwright-mcp-browser_handle_dialog`
- Diagnostics: `microsoft-playwright-mcp-browser_console_messages`, `microsoft-playwright-mcp-browser_network_requests`, `microsoft-playwright-mcp-browser_network_request`

Use the specific tool schema returned by `tool_search`. Do not assume every tool is available in every environment. Prefer accessible snapshots and standard UI actions over arbitrary page code; use code execution only when the browser tools cannot perform the required authorized action.
