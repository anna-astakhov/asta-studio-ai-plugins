---
name: case-study
description: Draft or update a case study about a project from its recorded history (direction.md files, archived OpenSpec changes, ADRs, screenshots, release notes). Use when Anna says "case study", "кейс", "опиши проєкт як кейс", "портфоліо", or after an app release. The draft lives in the project repo, never in the studio knowledge base.
---

# Case study

A case study shows how Anna thinks, not just the final screens. The portfolio is not part of the studio knowledge base: the draft goes into the project repo as `docs/case-study.md`, with visuals in `docs/case-study/`. Format: [`template.md`](template.md) next to this file.

## 1. Collect evidence (Claude)

From the project repo:
- Every `direction.md` in `openspec/changes/` and `openspec/changes/archive/` (references, options explored, chosen direction).
- `proposal.md` files for the problems solved, in order.
- ADRs and design decisions with reasons.
- Screenshots and recordings in `docs/case-study/` or produced by `ios-preview`.
- The project card in `KB/projects/` (dates, release, links); read only.

List what is missing (e.g. "no before/after screenshots for onboarding") and ask whether to capture it now.

## 2. Interview (5 questions max)

The story parts only Anna knows: why this problem, who it is for, the hardest decision, what she would do differently, results or feedback so far.

## 3. Draft

- Write `docs/case-study.md` in the project repo from the template. Use her answers in her voice; translate to English if she answered in Ukrainian, and show her the key sentences in Ukrainian to confirm the meaning.
- Every claim about results is backed by a source (App Store, analytics, a message); otherwise mark `toConfirm`.
- Client projects: only with the client's permission, which Anna confirms first.
- Propose 4–8 visuals with captions and where each file is.

## 4. Review

Ask Anna to edit the voice. Never publish anything and never write the case study into the knowledge base.

## Done when

- [ ] Draft written in the project repo, gaps listed, Anna has reviewed or knows what to review.
