---
version: 1
id: "refactor-loop"
name: "Code refactor loop"
schedule:
  kind: hourly
---

/simplify-code

# Instructions
- Scan all of the code module files in a random directory.
  - If you find nothing, investigate at least two more.
- Identify any high value refactor targets and address them.
- /commit your changes after you are done.
- Report what modules you investigated.
- Report what you changed.
- Clean the worktree of any remaining temporary artifacts

# Constraints
- Only use Luna 6 models for sub agents.
- If the `refactor` worktree/branch don't exists, then stop.
- Don't make any changes outside the worktree.
- Avoid computer use as this activity will be running in the background while the user is working on other task.
