---
name: explain
description: Explain the why behind a step, a decision, a tool or a concept in depth, adapted to what Anna already knows, and record what she learned. Use when Anna asks "why", "чому", "поясни", "explain", "як це працює", "what does this do", or seems unsure about something Claude just did.
---

# Explain

## 1. Check what Anna knows

Read `KB/learning/concepts.md`. Find the concept and its level (`new`, `familiar`, `confident`; unlisted means `new`).

## 2. Explain

Structure, in Anna's language, short paragraphs, no lecture:

1. **What it is**, in one or two sentences, without jargon (or with each term explained).
2. **Why we use it here**, tied to the current task.
3. **What the alternative would be** and what it would cost.
4. **An example from her own project** (a file, a screen, a command just run). Use a design analogy when it helps (e.g. a git branch is like duplicating a Figma page to try an idea).
5. **When she will meet it again**, one line.

For `familiar`, skip 1. For `confident`, answer only the specific question.

If a visual helps (a flow, a branch history, a layout), draw a small diagram.

## 3. Check and record

- Ask one short question that checks understanding only if the concept matters for the next steps.
- Offer to update `KB/learning/concepts.md`: add the concept or move its level up, with a one-line note. Write it through `asta-studio-core:kb` after Anna agrees.

## Rules

- Never pretend certainty; if something is unclear, say how to check it.
- Do not explain what Anna did not ask about. One concept per explanation unless she asks for more.

## Done when

- Anna has the answer; the learning table is updated or she declined.
