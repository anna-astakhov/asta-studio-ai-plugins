---
name: design-audit
description: Check a Figma mockup or built UI (web or SwiftUI) against Anna's design rules - numbers, nested radii, spacing, alignment to content, typography, identical elements, icons, accessibility - then auto-fix what the rules allow and list the rest for her decision. Use when Anna says "перевір макет", "перевір консистентність", "аудит", "design audit", "figma audit", or before delivering any UI Claude built.
---

# Design audit

The rules live in `KB/design/rules.md`; each rule says **auto-fix** or **report**. This skill only applies them. Never copy rule values into this file.

## 1. Load

- Read `KB/design/rules.md`. For Figma components also read `KB/design/figma-conventions.md`.
- Figma: load the `figma-use` skill before any `use_figma` call.

## 2. Collect values

- **Figma:** read node properties - size, position, padding, `itemSpacing`, corner radius, stroke, font size / weight / case, fills, icon components. Work frame by frame; do not guess from a screenshot.
- **Code:** read the computed values (CSS custom properties and computed styles in the browser, or the SwiftUI modifiers and tokens in use). Check every breakpoint the project supports.

## 3. Check every rule

Go through all sections of `rules.md` in order, then its checklist. Group findings by element type so repeated problems show as one item.

## 4. Fix

- Apply only fixes marked **auto-fix**, and only where the rule allows it (some rules auto-fix in code but only report in Anna's Figma files).
- In code, fix at the source: the shared token, component or class, never a one-off override.
- Leave everything marked **report** untouched.

## 5. Reply

In Anna's language, two short lists:

- **Виправила** / **Fixed**: where, old → new.
- **Потребує твого рішення** / **Needs your decision**: where, what, the proposed fix.

If everything passes, say so in one line. For code, add a before/after screenshot of anything visible that changed.

## Build mode

When Claude builds UI (in `build` or `explore` mocks), it follows `rules.md` from the start and runs steps 2-3 on the result before showing it.

## Adding a rule

When Anna describes a new rule, wait for her full description, then add it to `KB/design/rules.md` (not here) with its scope, exceptions and action.

## Done when

- [ ] Every rule in `rules.md` was checked.
- [ ] Auto-fixes applied at the source; report items listed with a proposed fix.
- [ ] Anna has the two lists (or the one-line pass).
