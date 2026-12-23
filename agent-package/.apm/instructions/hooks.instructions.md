---
name: "Hook File Guidance"
description: "Rules for authoring agent hook files."
applyTo: ".github/hooks/**/*.json"
---

# Customization Hook Patterns

Use these rules when editing Copilot hook files under `.github/hooks/`.

## Hook Shape

- Keep hooks deterministic, lightweight, and safe to run repeatedly.
- Prefer commands that format or validate the changed surface rather than broad repo-wide automation.
- Keep hook configuration focused on a single lifecycle purpose.

## Workflow Fit

- After an orchestrated code change, including scripts or executable configuration, `Task-Orchestrator` routes to `Code-Tester`, then to `Code-Reviewer` for non-trivial changes unless the user opts out of review.
- Prose-only and design-only work do not trigger the code gate. Add `Document-Author` or `Web-Researcher` only when the task needs that expertise.
- Use hooks to reinforce that workflow with automation, not to replace routing or agent responsibilities.

## Validation

- Ensure the JSON remains valid and uses the expected schema keys for the selected hook type.
- After editing hook files, run diagnostics on the touched file before considering the change complete.