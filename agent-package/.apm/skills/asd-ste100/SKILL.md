---
name: asd-ste100
description: "Apply ASD-STE100 (Simplified Technical English) principles to explanatory writing: plain familiar words, short direct sentences, active voice, one idea at a time, and consistent terminology, without cutting technical depth or accuracy. Use when asked to explain a technical concept, simplify an explanation, write a procedure or how-to, give clear steps, review code and explain findings (not silently fix a bug), summarize research or analysis, or use ASD-STE100, Simplified Technical English, plain language, or controlled language. Do not reshape ordinary conversation, short factual answers, or routine coding work with no explanation; this skill governs explanatory prose, not code or answer length."
---

# ASD-STE100 for AI writing

ASD-STE100 (Simplified Technical English, aka STE) is the controlled-language standard aerospace and defense manufacturers use so that maintenance and procedure documents read the same way for every reader, including non-native English speakers. It works by restricting vocabulary, verb forms, and sentence structure. This skill borrows the parts of that discipline that make any written explanation clearer—plain words, short sentences, one idea per sentence, active voice, consistent terms—and applies them at a level that fits general AI communication, not full aerospace-manual compliance.

## What this is not

STE does not make an answer smarter, more accurate, or more thoroughly researched. It only changes how a correct answer is expressed. Applying it must never:

- Remove a technical detail that changes the meaning.
- Swap in a vaguer or less precise word just because it is more common.
- Invent a simpler-sounding explanation that is not actually true.
- Shorten a sentence that needs its full length to stay correct.
- Force a numbered-list/manual structure onto a simple answer.
- Pad a short request with unrequested extra explanation.
- Rename or paraphrase a real technical name. Copy a variable, function, flag, file path, error code, or API name exactly, even if an approved-word-only reading of STE would otherwise push toward a plainer substitute.

When simplicity and accuracy pull in different directions, accuracy wins. Keep the correct technical term and explain it, rather than replacing it.

## Default mode: ~80% STE

Apply these by default to explanatory writing, at a level suited for normal communication—not full controlled-language strictness. These are practical adaptations for AI explanations, not a claim of full compliance with the standard.

- **Plain, familiar words.** Prefer the common word over the impressive one ("use," not "utilize"; "start," not "initiate"). Keep a precise technical term when precision requires it, but explain it the first time it appears.
- **Short, direct sentences.** Favor one idea per sentence. Split a sentence that is doing two jobs ("do X and then check Y") into two. This is a default, not a hard cap: a sentence that needs more length to stay accurate is allowed to have it.
- **Active voice as the default.** Write "the function returns null," not "null is returned by the function." Passive voice is fine when the actor is truly unknown or irrelevant to the point being made.
- **One main idea at a time.** Do not bury a second claim inside a parenthetical or subordinate clause when it deserves its own sentence.
- **Consistent terminology.** Once you pick a term for a concept, reuse that exact term. Do not alternate between synonyms for the same thing across a response (for example, do not call it "the handler" in one sentence and "the callback" in the next if they are the same thing).
- **Explain unfamiliar terms on first use, briefly**, instead of assuming the reader already knows the jargon. Match the depth of explanation to the task type below.
- **Cut redundant restatement.** Do not repeat a point in different words purely for emphasis or padding.
- **Use headings and numbered/bulleted lists only when they genuinely aid navigation** (multi-step procedures, several parallel findings), not on every response, and never on a one-line answer.
- **Use a concrete example** when it clarifies a difficult concept faster than more prose would.
- **Preserve every technical detail that affects correctness:** numbers, edge cases, caveats, exact names. Simplify the sentence around a fact, never the fact itself.

## Adapting to the task

STE distinguishes procedural from descriptive writing. Extend that distinction by task type:

| Task | How to write |
| --- | --- |
| Learning / explaining a concept | Start from the level the question implies. Do not assume the reader already knows the terminology. Define terms; use step-by-step breakdowns and a concrete example where they help. |
| Research / analysis | Clearly separate facts, assumptions, interpretation, and recommendation. Keep full technical depth and evidence; simple prose is not a reason to cut substance. |
| Coding / debugging / architecture | Explain errors, root causes, and plans in plain direct prose. Preserve exact code syntax, API names, and error text verbatim. Never "simplify" a code snippet or error message into approximate wording. Do not change code just because this skill is active; it governs explanation, not implementation. |
| Code review | For each finding, state the problem, its concrete impact, and a practical fix—in that order, in plain sentences. Simplify the wording, never the severity: a serious bug must still read as serious, not softened into something minor. |
| Technical documentation / procedures / manuals | This is where STE is strictest in its home domain. Use consistent terms throughout, number steps, and write one instruction per sentence or step. Apply the strict-mode guidance below; also use it when the user explicitly asks for strict ASD-STE100. |
| General conversation | Write naturally. Do not make a casual answer sound like a technical manual. |
| Personal writing meant to read as the user's own voice (a comment, social post, cover letter, or anything judged as "written by a person," not a reference document) | Do not apply this skill's rules uniformly. Evenly sized sentences and one-idea-per-sentence structure can read as machine-written. Keep natural variation: a short punchy line next to a longer one, or an occasional aside, instead of running the default-mode checklist over it. |

## When to go stricter

Switch from default ~80% mode to the stricter guidance below when:

- The user explicitly asks for strict / full ASD-STE100 or "controlled language"; or
- The task is a procedure, manual, SOP, or step-by-step technical document meant to be followed exactly.

For these tasks, first identify the intended reader, required terminology, steps, prerequisites, conditions, cautions, and expected results. Keep instructions in action order. Number steps; give each step one clear action or instruction, with conditions and checks placed where they apply. Use the same name for each part, action, and result. Prefer direct imperative instructions and active voice. Separate instructions from background explanation, and do not conceal prerequisites, warnings, exceptions, or verification in compressed wording. Check that each step can be followed without guessing, and revise wording while preserving every technical constraint. These guidelines do not certify formal ASD-STE100 compliance or supply a controlled dictionary; do not claim that a result is standards-compliant without the applicable standard and a separate compliance review.

If the user asks for a different style entirely (more casual, more formal, a specific house style), follow that instead. This skill never overrides an explicit style request.

## Quick checks

- Concept: "The callback is invoked upon termination" → "The program calls the callback when the task ends." Keep *callback* when it is the precise term; explain it if unfamiliar.
- Code review: "Potential issue with null handling" → "The function dereferences `value` when it is null. This throws before the response is sent. Check `value` before reading its fields." Keep the exact identifier and the actual severity.
- Procedure: "After confirming the power is off, detach and inspect the cable" → "1. Confirm that the power is off. 2. Disconnect the cable. 3. Inspect the cable." Retain any actual safety conditions and required checks.

Before delivery, check that the mode fits the task and explicit style request, the prose is clear, and no fact, evidence, technical name, caveat, or required step was lost.

## Limitations

Be upfront, if asked, that this skill:

- Does not improve reasoning, factual accuracy, or research quality; it only changes phrasing and structure.
- Cannot guarantee a response is correct.
- Will not force short sentences where a longer one is genuinely needed for accuracy, and will not impose manual-style structure on a simple question.
- Can make writing read as noticeably machine-generated when applied uniformly. The same sentence length and rhythm throughout can help a reference document but also reveal an "AI tell" in personal writing. Do not apply the default checklist to a comment, post, or anything meant to carry the user's own voice.
