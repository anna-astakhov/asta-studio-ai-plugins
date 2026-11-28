---
name: start
description: Pick the right way to work on a request before doing it, so small things stay small and big things get a spec. Use when Anna says "let's start", "почнімо", "з чого почати", "I want to…", "хочу зробити…", describes a new idea, feature, screen, fix or client request without saying how to proceed, or when it is unclear whether something needs a spec.
---

# Start: choose the work lane

The lanes are defined in `KB/constitution/work-lanes.md`. Read it if it is not already in context.

## Steps

1. Restate the request in one sentence in Anna's language. If one fact is missing that changes the lane (which project? client-visible?), ask that single question and stop.
2. Find the project: current folder's repo, its `AGENTS.md`, and its card in `KB/projects/`. If the work is a new project, go to step 4 with lane "new project".
3. Choose the lane with this test, top to bottom, first match wins:

   | Test | Lane | Next |
   |------|------|------|
   | Web client project and the client will see the change | Client stage | `asta-studio-web:client-kickoff` (new client) or `asta-studio-web:client-change` (after an approval) |
   | Obvious fix, no new behaviour, under ~30 minutes | Quick fix | Do it, then `asta-studio-core:save` |
   | Anna has no clear picture, wants versions, or has references to sort | Explore | `asta-studio-core:explore` |
   | A question must be answered before deciding | Investigation | `asta-studio-core:explore` with the output in `KB/investigations/` |
   | New behaviour, screen, flow, or a refactor worth reviewing | Change | `asta-studio-core:spec` |
   | New iOS app | New project | `asta-studio-ios:ios-setup` |
   | New web client | New project | `asta-studio-web:client-kickoff` |

4. Tell Anna the lane and why in two lines, plus the simplest version of the work. Example: "Це quick fix: колір кнопки, нової поведінки немає. Роблю й збережу." Then continue into that lane unless she objects.

## Fuzzy ideas

If the idea itself is unclear ("an app for…"), run a short go / clarify / stop check before any lane: who has the problem, how they solve it today, what the smallest useful version is. Conclude with one of: **go** (to explore or spec), **clarify** (list the questions), **stop** (and why). Record "stop" decisions on the project card or in `KB/investigations/` so the idea is not re-explored from zero.

## Done when

- Lane named with a reason, next skill started or Anna redirected it.
