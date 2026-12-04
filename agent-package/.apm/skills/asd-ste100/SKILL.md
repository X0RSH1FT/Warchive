---
name: asd-ste100
description: "Use ASD-STE100 (Simplified Technical English) principles to write or revise technical explanations, procedures, research summaries, and code-review findings. Use when the user asks for STE, plain language, controlled language, clearer technical prose, or instructions to follow. This skill governs prose, not code, answer length, or formal compliance."
---

# Write clear technical English with ASD-STE100 principles

Make technical information easier to understand without changing what it says. If a familiar word is less precise than the technical term, keep the term and explain it if the reader needs a definition.

## Choose the approach

- **If the reader needs to understand something**, lead with the answer, finding, or governing condition. Explain the mechanism or evidence next. Use an example when it makes a distinction easier to understand.
- **If the reader needs to perform a task**, use the procedure guidance below. In a document that mixes explanation and instructions, number the actions, not the background.
- **If the user requests strict STE**, apply controlled wording throughout the requested text. Distinguish an STE-style draft from verified compliance. A compliance claim requires a separate review against the applicable issue of ASD-STE100, its dictionary, and any project-specific terminology rules. Do not invent approved words or rule numbers.
- **If the user specifies a voice, audience, or house style**, follow that direction. Leave casual conversation, personal writing, and routine code changes alone unless the user asks for a prose revision. A short factual answer can stay short.

## Write explanations

- Prefer familiar, precise words: write “use” instead of “utilize.” Use one term for each concept. Do not merge distinct concepts just to make the vocabulary consistent.
- Prefer active voice when the actor is known and useful. If the source does not identify the actor, do not invent one to avoid passive voice.
- Give each sentence a clear purpose. Keep a condition with the statement it limits. Split a sentence when doing so clarifies the relationship, not to meet a word count.
- Copy identifiers, commands, flags, paths, units, and quoted error messages exactly. Simplify the prose around them.
- Preserve the strength of the claim. “May fail” does not mean “fails”; “must” does not mean “should.” In research or debugging, distinguish an observation from a proposed explanation.
- In a code review, state the problem, its concrete impact, and a practical fix. Keep the actual severity. A request to explain a finding is not a request to edit the code.

## Write procedures

1. State any prerequisite the reader must satisfy before starting.
2. Put actions in execution order. Use a numbered list when order matters. Start each instruction with a direct verb, or with a condition if the action applies only in that case.
3. Give each step one main action. Place a warning before the action it concerns. Keep exceptions and stop conditions where the reader must make the decision.
4. State how to recognize success when the source provides an observable result. If a missing detail prevents the reader from proceeding or verifying the result, identify the gap rather than guessing.

## Examples

**Keep the condition and the uncertainty.**  
Source: “If the cache is unavailable, the request may take longer.”  
Keep this sentence. “An unavailable cache slows the request” is shorter, but changes a possible delay into a certain one.

**Use a condition to guide an action.**  
Source: “A retry of the upload should only be attempted in the event of a `503` response.”  
Revision: “Retry the upload only if the server returns `503`.”  
Keep “only”: without it, the instruction no longer excludes retries after other responses.

## Check before delivery

Compare the result with the source or task evidence. Did an actor appear, a condition move, a warning come too late, or a possibility become a fact? Correct those changes before polishing the wording. Return the requested text; do not append this checklist unless the user asks for a review.