---
name: figma-components
description: Build or audit Figma components and design-system libraries with a usable instance panel - component properties (TEXT, BOOLEAN, INSTANCE_SWAP), variants, exposed nested instances and real slots via createSlot. Use for buttons with a swappable icon and editable label, cards and panels with slots, icon sets that swap cleanly, or fixing components that force digging into layers.
---

# Figma components

The conventions (what a finished component is, which mechanism for which need, naming, icon sets) are in `KB/design/figma-conventions.md`. The verified Plugin API calls and gotchas are in [`api-recipes.md`](api-recipes.md) next to this file. This skill is the order of work.

## 0. Before touching the canvas

1. Load the `figma-use` skill (mandatory before any `use_figma` call). For new foundations (variables, tokens, themes) also load `figma-generate-library`.
2. Read `KB/design/figma-conventions.md`, `KB/design/rules.md` and `KB/design/tokens.md`.
3. Write the component's API as one block (variants, text, booleans, swaps, slots) and get Anna's OK. Guessing the property split after the layers exist is the most expensive mistake.

## 1. Build (do not reorder)

1. **Tokens first:** bind colour, radius, spacing and type to variables or styles. Retrofitting later means editing every variant.
2. **Auto layout everywhere**; buttons and rows hug both axes. Sizing `HUG`/`FILL` only works after `appendChild`.
3. **Names:** name every layer a property touches after the property.
4. **Base component + all content properties** (text, boolean, instance swap), each bound to its layer. A property not linked to a layer does nothing.
5. **Variants last:** clone the base per variant, name `Prop=Value, Prop=Value`, `combineAsVariants`, then lay the children out (they stack at 0,0).
6. **Slots** via `createSlot()`.

Exact calls and the traps (keys re-keyed on combine, swap default id vs preferred key, slot restrictions) are in `api-recipes.md`.

## 2. Verify (not optional)

1. Re-read `componentPropertyDefinitions` from the set (keys change on combine).
2. Create an instance and push a non-default combination through `setProperties`: a long label, `Show icon: false`, a swapped icon, another variant.
3. Append real content into every slot and confirm the parent grows.
4. Screenshot and look: layout resizes, icon aligned, nothing clipped, no binding silently ignored.
5. Run `asta-studio-core:design-audit` on the component.

## 3. Audit mode (existing components)

Report the most damaging first, each with its fix:

1. Layers that force entering the instance → missing text / boolean / swap property.
2. Variant axes encoding content or presence → convert to swap or boolean; delete redundant variants.
3. Variant sets above ~40 members, or axes that only ever combine one way.
4. Inconsistent axis names or values across sibling components.
5. Properties declared but not bound, or bound on some variants only.
6. Default layer names on bound layers; property names like `Property 1`.
7. Hardcoded hex, radius, spacing or type where a variable exists.
8. Fixed sizing where hug/fill is meant; text that clips.
9. Useful nested properties not exposed (`isExposedInstance`).
10. Detached copies that should be instances.
11. Arbitrary-content areas faked with a fixed frame → slot.
12. Icon set with mixed frame sizes or names, so swaps land misaligned.

## Reply

In Anna's language: what the designer will now see in the panel, what was verified, and anything left manual.

## Done when

- [ ] API agreed before building.
- [ ] Verification steps 1-5 done, with a screenshot.
- [ ] Anything left manual is named.
