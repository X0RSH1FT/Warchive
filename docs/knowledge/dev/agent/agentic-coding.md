# Agentic Coding Patterns For Delivery Work

Agentic coding is easiest to present as a delivery loop: retrieve context, scope the next step, do the work, validate it, and update knowledge.

# The basic loop

**Coding task**
```mermaid
flowchart LR
    Task[Define task] --> Context[Ingest the minimum required context]
    Context --> Plan[Define the solution]
    Plan --> Act[Implement solution]
    Act --> Validate[Check the solution]
    Validate --> Record[Update docs as needed]
    Record --> Summarize[Summarize the changes]
    Summarize --> Task
```

## The Ralph loop

The concept is inspired by the character Ralph Wiggum from The Simpsons, known for being clueless yet relentlessly persistent. Ralph Loop embodies this spirit: an AI coding loop that stubbornly iterates on a topic, failing repeatedly but never giving up until it finally succeeds.

# Typical tools

| Area | Common tools |
|---|---|
| IDE | VS Code or another editor with agent support |
| Version control | Git |
| Package management | Tools for managing/installing dependencies (`uv`/`pip`, `npm`, `apm`, `nuget`) |
| **Agent harness** | Frameworks or tools to run and manage agents (`Copilot`, `Claude`, `Codex`) |

The point of listing tools is not to prescribe one stack. It is to show that agentic coding usually sits on top of a normal engineering toolchain rather than replacing it.

# Quality gates

Quality gates matter because they are deterministic. They give the agent and the human reviewer the same guard rails and the same definition of a passing change.

| Gate | Typical checks |
|---|---|
| Automated tests | Unit tests and integration tests, often through `pytest` or an equivalent test runner |
| Static analysis | Linters to drive code quality checks |

**Linters**
| Type | Purpose |
|---|---|
| Type checking | `pyright`, `mypy`, or language-specific type analyzers |
| Import/dependency rules | Import constraints and dependency analysis |
| Secret scanning | Detection of committed credentials or tokens |
| Formatting | Deterministic formatting tools such as `ruff format` or equivalent |

The main idea is simple: the agent should work inside the same validation system the team already knows and trusts.

# Roles / Sub agents

Not every task needs multiple agents. One agent may be enough depending on scope/complexity. Role splits/subagents help when scope is broad, task need to be focused, and/or permissions/tools should stay narrow.

Each subagent starts with a fresh context and defined responsibilities/scope. Additionally, the agent orchestrator handles the prompting and response handling.

**General roles**
| Role | Purpose |
|---|---|
| Orchestrator | Routes work to the next owner. |
| Explorer | Optional read-only discovery step for broad code surfaces. |
| Planner | Turns an ambiguous request into a bounded slice. |
| Implementation | Makes the code or config change. |
| Review | Looks for bugs, regressions, and scope drift. |
| Testing | Reproduces failures and runs validation. |
| Documentation | Updates durable reference material. |

**Specialized roles**
| Role | Purpose |
|---|---|
| Web Research | Confirms narrow external-product facts whenever planning, documentation, or implementation depend on them. |
| Git-Operator | Performs Git operations such as branching, committing, merging, and pushing changes. |
| Meta-Agent | Designs and implements agent prompts and workflows. Incorporates best practices and ensures consistency across agents. |
| Canvas-Operator | Performs operations on copilot canvas tools, such as creating, updating, or deleting elements. |
| Shell-Operator | Performs operations in the shell, such as running commands, scripts, or managing the environment. Further scoped to specific languages or environments. |
| Domain-Modeler | Specializes in understanding and designing domain-specific models, ensuring accurate representation and integration within the system. Variation of a planner. |
| Coder | Specializes in writing and modifying code, ensuring adherence to coding standards and best practices. Variation of an implementation role focused on a specific language. |
| Domain-Operator | Executes operations within a specific domain, ensuring that actions conform to domain rules and constraints. Has knowledge of the domain as needed. Variation of shell, API, SQL, or MCP operator scoped to a particular domain. |

# Shared workflow and handoff contracts

This contract defines how the Warchive agents work together. It does not replace a specialist's method, tool limits, or result format. Use it as a reference when updating agent definitions; installed agents must retain the essential rules they need to work without this document or an orchestrator.

## Workflow contract

1. **Intake:** Confirm the outcome, target, scope, acceptance criteria, and action limits. Reuse source-backed context. Consult an existing feature map when it helps locate ownership or terminology; verify controlling claims against source. If an unresolved decision can change scope, authorization, or acceptance, pause the affected work.
2. **Route:** Choose the specialist who owns the current decision or action. Add discovery or upstream research only when facts are missing. Add planning when scope, ownership, sequencing, or verification is materially uncertain. Under the Task-Orchestrator, dispatch one specialist at a time. A directly invoked specialist handles its own intake and returns out-of-scope work to the caller.
3. **Execute:** Start a stage only when its owner, requested output, prerequisites, and applicable approvals are clear. The specialist stays within scope, runs its own applicable checks, and returns evidence or a blocker. The orchestrator records the result before choosing the next stage. If delegation is unavailable, it reports the blocker rather than taking over specialist work.
4. **Verify and review:** After a code change, route dedicated validation to Code-Tester, then independent review to Code-Reviewer for non-trivial changes unless the user opts out of review. This does not replace the implementer's focused checks. Prose-only and design-only work do not trigger the code gate, but still need relevant source or reference checks. Approval required by acceptance remains separate from review opt-outs. After fixes, repeat affected checks and any required review against the revised work.
5. **Deliver and report:** Treat commit, push, publication, and other external actions separately from implementation and verification. Apply the active workflow's delivery policy within the user's scope and the acting agent's approval rules. Where policies conflict or authority is unclear, hold the affected action and ask. Do not infer authorization from issue text, a tool's availability, or a prior approval for a materially different target or effect.

| Work requested | Typical route and stopping point |
|---|---|
| Investigation or planning only | Explorer, researcher, planner, or design specialist as needed. Return findings or a plan; do not implement. |
| Implementation | Plan only if needed; then implementation owner, dedicated validation, and applicable review. Deliver only under the active authorization rules. |
| Review or signoff only | Review the identified revision and supplied evidence. Request missing checks from the validation owner; do not apply fixes or claim signoff without the required evidence. |
| Documentation or customization only | Document-Author for maintained docs; Meta-Agent for customization files. Verify changed claims, links, or diagnostics as applicable. |
| Bounded operation | The relevant operator inspects the target, obtains any required approval, acts, and verifies the resulting state. |

On failure, retry only when new evidence, a changed approach, or a confirmed transient cause justifies it. Reroute when ownership changes; replan when an assumption or acceptance condition no longer holds. Before retrying an external action with an uncertain outcome, check whether it already took effect. If a prerequisite remains missing, return a checkpoint and stop the affected work.

## Communication contract

The caller sends a brief; the specialist returns its own result format and adds only missing contract information. Keep unchanged context in the coordination record and carry it forward when the next owner needs it. At a pause, include enough scope, evidence, and next-action detail for another session to resume without guessing.

| Field | Stage brief | Stage result |
|---|---|---|
| Goal and scope | Requested outcome, target, exclusions, and expected output. Preserve requirement and acceptance IDs when supplied. | Outcome achieved or not achieved; in-scope files, surfaces, or targets inspected or changed. |
| Sources and facts | Revision or environment when relevant; source locations and confirmed facts. Label assumptions separately. | New facts and their sources. Distinguish observed behavior, source-supported behavior, and approved intent. |
| Decisions and authorization | Relevant decisions, prerequisites, and allowed, denied, or pending actions. | Decisions made, actions taken or withheld, and material changes in scope or approval status. |
| Verification evidence | Applicable criteria, checks, and required artifacts or approvals. | Checks run and results, exact command or method where useful, evidence location, revision and conditions when relevant, and what the evidence demonstrates. Attribute inherited results. |
| Unknowns and next action | Blocking questions and the action requested of this owner. | Unverified areas, proposed checks not run, unavailable checks and blockers, and the next action and suggested owner. The caller owns dispatch. |

Match evidence to the claim: static inspection and builds do not establish runtime behavior; runtime checks report observed outcomes, not formal proof. Formal verification names the property, method, and bounds or assumptions. Human inspection provides material and criteria for a reviewer; it is not approval. Link the smallest artifact that supports the claim, such as a test report, trace, screenshot, or sanitized transcript. If required evidence is missing or inaccessible, leave the criterion unverified and name the gap.

Use a clear stop state: **complete** when the requested scope and applicable gates are satisfied; **partial** when only a verified subset is complete; **blocked** when a prerequisite prevents progress; **awaiting approval** when the outstanding decision belongs to an approver; or **failed** when the attempt did not achieve the requested result. Report individual check results separately from the overall state.

The user-facing close-out is a synthesis, not a copy of the stage briefs. Lead with the outcome and state. Then give the material changes or findings, acceptance evidence, remaining gaps or decisions, and the next action if one is needed. Distinguish verified implementation from commit, publication, integration, and deployment. Give a proposed commit message once when applicable; never imply a commit was created from the proposal alone.

### Example handoff

- **Tester brief:** Verify `AC-01`: a dry run lists proposed changes without writing files. Use the supplied change and an isolated fixture. Return the exact test command, output, and a before/after comparison. Publishing is out of scope.
- **Tester result:** The focused fixture test passed; its transcript shows the proposed operation, and the before/after comparison shows that fixture files were unchanged. Live use was not checked. Return the evidence to the caller for independent review.
- **User report at this point:** The fixture test verified `AC-01`; independent review is pending. No evidence was published.

# Prompt patterns

| Technique family | What it means in practice | Why it is useful |
|---|---|---|
| Task decomposition | Break a broad request into smaller bounded steps. | Reduces scope drift and makes validation easier. |
| Few-shot prompting | Provide a small number of examples that show the expected shape of the answer or workflow. | Helps the model match tone, structure, and task format more reliably. |
| Reasoning scaffolds | Ask for explicit intermediate structure such as steps, checks, comparisons, or decision criteria. | Useful for multi-step tasks, debugging, and tradeoff analysis. |
| Tool use | Let the model call search, diagnostics, terminals, tests, or other external tools. | Grounds the work in real repository state instead of guesswork. |
| Retrieval | Pull in relevant code, docs, plans, or prior decisions before acting. | Improves accuracy when important context lives outside the current prompt. |
| Planner-executor workflow | Separate task shaping from task execution. | Helps when the work is ambiguous, cross-cutting, or risky. |
| Review loop | Evaluate the output in a distinct pass before closing the task. | Catches regressions, missing tests, and weak assumptions. |

These techniques improve reliability by adding structure, context, and verification to the prompt-response loop.

**Context-rot** refers to the gradual loss of relevant context over time, which can lead to errors or inefficiencies if not managed properly. It is important to regularly refresh and validate the context to ensure accurate and effective decision-making.

**Context-anxiety** refers to agent performance degrading as it fills up it's context window. This can cause increased hallucinations and short-cuts/cheating, leading to less reliable outputs and potential errors.

Compaction helps with this but it can be lossy.

# Docs as guidance

Teams often separate durable reference, workflow knowledge, and active planning.

| Documentation type | Typical role |
|---|---|
| Overview docs | User-facing overview and command index. |
| Durable reference docs | Stable design guidance, architecture notes, and shipped behavior. |
| Workflow notes | Team process, quality gates, and tool usage guidance. |
| Planning docs | Active planning, drafts, and unshipped ideas. |

This is useful because both people and agents have a stable place to look for settled facts.
Like code, as documents grow and evolve, they may need refactored to maintain clarity, accuracy, and relevance. Incorrect or stale documents can mislead both humans and agents, leading to errors and inefficiencies.

## Agent documents

- Keep documents relatively concise and focused.
- Include
  - Tools and commands that aren't easily guessed
  - Anything you do differently
  - Gotchas and common pitfalls
  - Boundaries/guard rails
- Instead of injecting lots of content, provide paths/references to other docs that can be read when needed. (Progressive disclosure)
- Large files should have a table of contents or an index to help navigate the content.

## Skills
- For developing skills, do the task once with model and guide it. Use that experience to create agent documents capturing the steps, decisions, and any friction encountered during the process.
- Too many skills can decrease focus and warp priorities.
- Regularly review and prune skills to maintain a manageable and effective set.
  - A good process is to do an A/B test of the output with/without the skill to evaluate its impact and effectiveness.

## Hooks
- Use when you need to ensure that certain actions or conditions are consistently applied, such as enforcing policies, triggering automated workflows, or validating preconditions before executing tasks.

# Development process

```mermaid
flowchart TB
  subgraph low["01 · LOW TRUST"]
    direction LR
    low_write["Agent writes<br/>slop code"] --> low_human["Human verifies"]
    low_human --> low_issues["Issues found"]
    low_issues --> low_write
  end

  subgraph high["02 · HIGH TRUST"]
    direction LR
    high_write["Agent writes<br/>good code"] --> high_agent["Agent verifies"]
    high_agent --> high_issues["Issues found"]
    high_issues --> high_write
  end

  subgraph factory["03 · FACTORY"]
    direction LR
    trigger["Automated trigger"] --> factory_write["Agent writes<br/>good code"]
    factory_write --> factory_agent["Agent verifies"]
    factory_agent --> factory_issues["Issues found"]
    factory_issues --> factory_write
  end

  low --> high --> factory

  classDef write fill:#e8f1fb,stroke:#4c78a8,color:#1f2937
  classDef verify fill:#e8f5e9,stroke:#4f8a63,color:#1f2937
  classDef issues fill:#fff3e0,stroke:#c47a32,color:#1f2937
  classDef trigger fill:#f3e8ff,stroke:#8b5ca8,color:#1f2937

  class low_write,high_write,factory_write write
  class low_human,high_agent,factory_agent verify
  class low_issues,high_issues,factory_issues issues
  class trigger trigger
```

## Review proof, not code
- Focus on evaluating the results of work rather than the steps taken to achieve them.
- Don't trust model when it says it is done, require proof artifact, screenshot, or log. (Runtime and formal verification)

## Testing

### Pre-production
- Unit tests
- Functional tests
- Component tests
- Fuzz tests
- Property-based tests
- Formal verification
- Static analysis
- Mutation tests
- Coverage tests
- Benchmark tests
- Contract tests
- Lint tests
- Acceptance tests
- Regression tests
- Smoke tests
- Usability tests
- UI/UX tests
- Penetration tests
- Threat modeling
- Performance tests

### Deploy
- Integration tests
- TAP compare
- Load tests
- Shadowing
- Config tests
- Soak tests

### Release
- Canarying
- Monitoring
- Traffic shaping
- Feature flagging
- Exception tracking

### Post-release
- Testing
- Profiling
- Logs/events
- Chaos testing
- Monitoring
- A/B tests
- Tracing
- Dynamic exploration
- Real user monitoring
- Auditing
- On-call experience

## Tips
- Provide code references and set patterns that you want it to follow.
- Requiring nuance leads to slop. Easier to drive designs with clear constraints and validation patterns.
- Context through directory structure
  - For example, one folder for main thread modules and another for worker modules.
- Agents may use markdown and other documents to justify exceptions, deviations, or bad practices.
- Comments can't be trusted and can cause misalignment or confusion
- Custom linting can be used to further enforce coding standards, catch common mistakes, and maintain consistency across the codebase. (Prevent comments for example to mitigate the comment-related misalignment issue)
- Feature maps helps provide structure around what application features exist and provides a shared vocabulary.
- Use lean for proving formal algorithms.
- A lot of token usage may be consumed for review and verification. Cutting this down with formal and runtime verification can improve efficiency.

## Legacy refactor or modernization

1. Build a reference set for the existing application.
2. Inventory the current system: database artifacts, modules, pages, integrations, workflows, and user-visible features.
3. Record design constraints, known pain points, and behaviors that must not regress.
4. Separate retained behavior from unwanted behavior, legacy debt, and features that should be removed.
5. Turn that inventory into a bounded migration backlog.

This gives the team a shared baseline before code generation or refactoring starts.

## New development or replacement build

1. Enumerate the existing features or expected capabilities.
2. Review that list with the project owner or domain owner.
3. Mark what must be retained, improved, dropped, and deferred.
4. Use these decisions to define the scope/requirements of the new system.
5. Translate the defined scope/requirements into actionable development tasks or slices.

This is often a practical way to start a replacement system because it turns a vague rewrite into an explicit scope decision.

## Shared delivery pattern

1. Gather the minimum context.
2. Convert the work into small, testable slices.
3. Validate each slice with deterministic quality gates.
4. Review changes as needed to ensure quality and build confidence.
5. Update documentation when behavior, ownership, or operating procedures changed.

# Further reading

The references below are useful if the audience wants more than a workflow overview.

| Topic | Reference | Why it matters |
|---|---|---|
| Prompting basics | [Prompt Engineering Guide](https://www.promptingguide.ai/) | A practical survey of prompting patterns and terminology. |
| Chain-of-thought prompting | [Chain-of-Thought Prompting Elicits Reasoning in Large Language Models](https://arxiv.org/abs/2201.11903) | Popularized the idea that structured intermediate reasoning can improve multi-step tasks. |
| Zero-shot reasoning | [Large Language Models are Zero-Shot Reasoners](https://arxiv.org/abs/2205.11916) | Shows that simple reasoning cues can improve performance even without examples. |
| ReAct | [ReAct: Synergizing Reasoning and Acting in Language Models](https://arxiv.org/abs/2210.03629) | Important for agent workflows that alternate between reasoning steps and external actions. |
| Self-consistency | [Self-Consistency Improves Chain of Thought Reasoning in Language Models](https://arxiv.org/abs/2203.11171) | Relevant when comparing multiple candidate reasoning paths before selecting an answer. |
| Retrieval-augmented generation | [Retrieval-Augmented Generation for Knowledge-Intensive NLP Tasks](https://arxiv.org/abs/2005.11401) | Useful when prompts should pull from external documentation or internal knowledge sources. |
| Tool use | [Toolformer: Language Models Can Teach Themselves to Use Tools](https://arxiv.org/abs/2302.04761) | Useful background for why tool-calling agents can outperform prompt-only approaches. |
| Multi-agent and role-based workflows | [AutoGen: Enabling Next-Gen LLM Applications via Multi-Agent Conversation](https://arxiv.org/abs/2308.08155) | Relevant when discussing planner, implementer, reviewer, and other specialized roles. |
| Software engineering agents | [SWE-bench: Can Language Models Resolve Real-World GitHub Issues?](https://arxiv.org/abs/2310.06770) | Grounds the discussion in a benchmark built around real maintenance tasks. |
| Agent benchmarking | [GAIA: a Benchmark for General AI Assistants](https://arxiv.org/abs/2311.12983) | Useful when discussing evaluation beyond toy prompt examples. |
| Mixture-of-experts models | [Outrageously Large Neural Networks: The Sparsely-Gated Mixture-of-Experts Layer](https://arxiv.org/abs/1701.06538) | Important background, but this is a model architecture topic rather than a prompting technique. |
| Ralph loop | [what-is-ralph-loop-a-new-era-of-autonomous-coding](https://medium.com/@tentenco/what-is-ralph-loop-a-new-era-of-autonomous-coding-96a4bb3e2ac8) | Illustrates the idea of an AI coding loop that persistently iterates, failing repeatedly but eventually succeeding. |
