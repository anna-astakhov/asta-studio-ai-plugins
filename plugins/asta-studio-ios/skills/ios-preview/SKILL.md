---
name: ios-preview
description: Build the iOS app, run it in the simulator and take screenshots in light mode, dark mode and the largest accessibility text size, so Claude and Anna see the real result instead of describing it. Use when Anna says "покажи", "show me", "як це виглядає", "preview", "screenshot", after each build task group, or before a design review.
---

# iOS preview

This skill's folder has `preview.sh`, which builds, installs, launches and screenshots the app. Status: written for the first pilot; fix it here if a step fails on Anna's Mac and bump the plugin version.

## 1. Find the build settings

- If the repo's `AGENTS.md` names its own screenshot command (for example Lehit's `tools/screens.sh <state>`, which opens any state with launch arguments), use that command instead of `preview.sh` for the screens it covers, then add the dark and largest-text shots it does not take.
- Scheme: from the repo's `AGENTS.md`, else `xcodebuild -list`.
- Device: from `AGENTS.md`, else `iPhone 16` if available (`xcrun simctl list devices available`).
- Screens beyond the first one: the app opens on its first screen. To capture another screen, prefer a launch argument or a debug deep link that the app already supports; if none exists, propose adding a small debug-only launch argument as a task in the current change, rather than clicking through the UI by hand.

## 2. Run

```bash
bash "<this skill folder>/preview.sh" --scheme <Scheme> --out docs/screenshots/<change-or-topic> [--device "<name>"]
```

`build/` and the screenshots folder: make sure `build/` is in `.gitignore`. Screenshots worth keeping for the case study go to `docs/portfolio/`; others are working files (ask before committing them).

If the build fails, show the first real error (file, line, message), not the whole log, and fix or explain it. If the same error persists after two attempts, stop and explain.

## 3. Look and report

- Read every screenshot yourself. In Anna's language, say in 2–4 lines what is on screen and anything that looks wrong (truncation at the largest text size, contrast in dark mode, safe areas).
- Show Anna the images.
- For a design review, pass the image paths to the `design-critic` agent with the change's `direction.md` and the KB path.

## 4. Optional: SwiftUI previews

For a component that is hard to reach in the running app, add or update a `#Preview` for it with the states from the specs (empty, loading, error, success). Previews are for Anna working in Xcode; Claude's own check uses the simulator screenshots above.

## Done when

- [ ] Three screenshots (light, dark, largest text) taken and shown, problems listed or "none seen".
