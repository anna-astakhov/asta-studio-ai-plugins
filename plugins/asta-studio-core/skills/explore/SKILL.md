---
name: explore
description: Diverge-then-converge exploration for UI, UX and product ideas before any code. Use when Anna has no final picture, wants several versions, sends references (screenshots, links, Figma frames), says "let's try options", "давай кілька варіантів", "не знаю як краще", "хочу щось середнє між", or before writing a spec for a visible change. Produces a recorded direction instead of endless code iterations.
---

# Explore

Anna explores a lot and often combines the best parts of several versions. This skill makes that cheap and keeps what was learned. Read `KB/design/taste.md`, `KB/design/rules.md` and, if the topic matches, `KB/design/references/` and `KB/design/patterns/` first.

## 1. Frame (1 message)

- Goal of the screen or flow in one sentence; who uses it; the one thing it must do well.
- Constraints: platform (iOS / web), existing tokens and components, deadline.
- Ask at most 3 questions, only those that change the options.

## 2. Collect references

For every reference Anna gives, write one line: source, what exactly to take (layout, type, colour, motion, copy tone), what not to copy. Ask what she likes in it if it is not obvious. Never copy brand assets or text.

To find references yourself, use Mobbin (screens and flows of real apps): follow [`mobbin.md`](mobbin.md) next to this file. Anna's other sources (Land-book, Behance, Dribbble, Awwwards) she browses herself.

## 3. Diverge: 3–4 contrasting options, low fidelity

- Options must differ in an important way (structure, density, navigation, tone), not in colour shades.
- Show them cheaply, in this order of preference:
  1. A short text description each, plus an ASCII or simple layout sketch.
  2. One quick mock with all options side by side (a single HTML page, or a single SwiftUI preview file with the options as separate previews).
- Do not build options inside the real app code.
- Mocks follow `KB/design/rules.md` from the start; the options differ in direction, never in breaking the rules.
- For each option: one line on who it suits and its main trade-off.

## 4. Converge

- Ask Anna what she likes and dislikes in each, then propose a combined direction that names which part comes from which option.
- One round of refinement at a time; say which single thing changes per round.
- Stop after three rounds without convergence and say what is still undecided.

## 5. Record

- If an OpenSpec change exists or is about to be created: write the result as that change's `direction.md` (template in the `asta-studio` schema).
- Otherwise save notes to the project's `docs/explorations/<date>-<topic>.md` with the same headings, and move them into `direction.md` when the change is created.
- New lasting preferences go to `KB/design/taste.md`; reusable references to `KB/design/references/` (ask first).

## Teaching notes

Name the design principle behind each option in one line (e.g. progressive disclosure, F-pattern, thumb zone) when its level in `KB/learning/concepts.md` is `new` or missing.

## Done when

- [ ] A chosen direction with reasons is written down, and Anna agreed to it.
- [ ] Next step proposed: usually `asta-studio-core:spec`.
