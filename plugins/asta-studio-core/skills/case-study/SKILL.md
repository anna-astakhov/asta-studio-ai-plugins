---
name: case-study
description: Draft or update a product portfolio case study from a project's recorded history (direction.md files, archived OpenSpec changes, ADRs, screenshots, release notes). Use when Anna says "case study", "кейс", "портфоліо", "опиши проєкт для портфоліо", after an app release, or when finish mentions the material is ready.
---

# Case study

Anna is heading toward a product design engineer role; a case study shows how she thinks, not just the final screens. Read `KB/studio/portfolio-strategy.md` and the template `KB/portfolio/_case-study-template.md`.

## 1. Collect evidence (Claude)

From the project repo:
- Every `direction.md` in `openspec/changes/` and `openspec/changes/archive/` (references, options explored, chosen direction).
- `proposal.md` files for the problems solved, in order.
- ADRs and design decisions with reasons.
- Screenshots and recordings in `docs/portfolio/` or produced by `ios-preview`.
- The project card in `KB/projects/` (dates, release, links).

List what is missing (e.g. "no before/after screenshots for onboarding") and ask whether to capture it now.

## 2. Interview (5 questions max)

The story parts only Anna knows: why this problem, who it is for, the hardest decision, what she would do differently, results or feedback so far.

## 3. Draft

- Write `KB/portfolio/<project>.md` from the template. Use her answers in her voice; translate to English if she answered in Ukrainian, and show her the key sentences in Ukrainian to confirm the meaning.
- Every claim about results is backed by a source (App Store, analytics, a message); otherwise mark `toConfirm`.
- Propose 4–8 visuals with captions and where each file is.

## 4. Review

- Ask Anna to edit the voice; never publish anything.
- Update the index in `KB/portfolio/README.md` and the card's Portfolio line.

## Done when

- [ ] Draft written, gaps listed, Anna has reviewed or knows what to review.
