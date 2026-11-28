---
name: reflect
description: Short retrospective after a milestone (a finished change, a released app version, a launched client site, a hard session) that turns what happened into concrete improvements for skills or the knowledge base. Use when Anna says "reflect", "ретро", "що покращити", "lessons learned", or when finish or handoff offers it. Also use when Claude notices the same manual step for the third time.
---

# Reflect

Five minutes, not a ceremony.

## 1. Gather (Claude, silently)

- What the milestone was; how long it took; how many iterations or failed attempts.
- Where time or tokens went: repeated explanations, loops, rework after feedback, missing facts.
- Which skills were used and where they did not fit.

## 2. Ask Anna three questions (one message)

1. What went well and should stay?
2. What was annoying or slow?
3. Anything Claude should do differently next time?

## 3. Turn answers into actions

Classify each point and propose a concrete action:

| Kind | Action | Where |
|------|--------|-------|
| Missing or wrong fact | Fix the page | KB, via `asta-studio-core:kb` |
| Repeated procedure | New or changed skill | `KB/feedback/skill-backlog.md` |
| A skill step that did not fit | Change the skill | `KB/feedback/skill-backlog.md` |
| Reusable web piece (section, form handler, pattern) | Reuse note or pattern | `KB/design/patterns/` or `KB/platforms/web/README.md` |
| Design preference revealed | Update taste | `KB/design/taste.md` |
| Something Anna learned | Level up | `KB/learning/concepts.md` |
| Process too heavy or too light | Adjust lanes | `KB/constitution/work-lanes.md` |

Also say plainly if nothing needs to change.

## 4. Write

After Anna agrees, write the entries (one commit in the KB: `docs(feedback): reflect on <milestone>`). For skill changes Anna wants now, edit the skill in `asta-studio-ai-plugins`, bump the plugin version in both `plugin.json` and `marketplace.json`, run `claude plugin validate .`, commit and push (see its `CONTRIBUTING.md`).

## Done when

- [ ] Actions agreed and written, or "no changes" stated.
