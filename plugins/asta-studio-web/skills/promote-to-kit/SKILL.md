---
name: promote-to-kit
description: Bring a fix, a block variant, a project block or a lesson from a client project back into the web kit (template-site-builder) so the next project starts with it. Use when Anna says "add this to the template", "занеси в темплейт", "це знадобиться в інших проєктах", when a bug is found that comes from the kit, or when reflect or handoff finds something reusable.
---

# Promote to kit

## 1. Record it

Add a row to `KB/feedback/kit-backlog.md` (date, source project, what, kind: fix / variant / block / doc, status `open`), via `asta-studio-core:kb`. Record first even if the work happens later.

## 2. Decide the size

| Size | Test | Path |
|------|------|------|
| Small fix | A bug or doc correction, no new behaviour | Branch + PR in the kit |
| Reusable variant or block | A project block from `src/blocks/project/` that is generic | OpenSpec change in the kit (`asta-studio-core:spec`) |
| Process or architecture | Touches how the kit works | Link to the kit engineering review in `KB/investigations/`; OpenSpec change after it |

## 3. Generalise before moving

For variants and blocks: remove client copy, client assets and client-specific tokens; make every text and image a field; use semantic tokens only; follow the kit's block contract and rules in its `AGENTS.md` (library blocks live in the kit; client repos never edit them). Check it at 1440 / 768 / 390 px with the `visual-checker` agent.

## 4. Land it in the kit

Through the chosen path, with the kit's checks green. Update the kit's docs (the `docs-sync` agent). Mark the backlog row `done` with a link.

## 5. Existing client copies

Say plainly which existing copies would benefit and that they do not update automatically (each is a one-off copy of the template today). Ask Anna whether to port it to any of them.

## Done when

- [ ] Backlog row exists; for promoted items, merged in the kit and marked `done`.
