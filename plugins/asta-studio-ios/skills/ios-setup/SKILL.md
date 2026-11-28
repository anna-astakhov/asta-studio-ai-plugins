---
name: ios-setup
description: Start a new iOS app from an idea to a repository that builds in the simulator, with studio docs, OpenSpec and a project card. Use when Anna says "нова апка", "new iOS app", "хочу зробити застосунок", "set up the Xcode project", or start chose the New project lane for iOS.
---

# iOS setup

Follow `KB/runbooks/new-ios-project.md`; read `KB/platforms/ios/README.md` for current defaults and open decisions.

## 1. Idea in one page

- If the idea is fuzzy, run the go / clarify / stop check from `asta-studio-core:start` first.
- Write a short brief with Anna: problem, audience, the one core flow, what success looks like, what is out of scope for version 1. Keep it for the project card and the case study.

## 2. Xcode project (Anna, guided)

Give Anna the exact clicks from the runbook (File → New → Project → iOS → App; SwiftUI; Swift; her team; "Create Git repository" ticked; save under the projects folder). Ask for the folder path when done. Explain in one line why Xcode does this step (signing and project settings).

## 3. Studio files (Claude)

In the new repo:

- `.gitignore`: `.DS_Store`, `xcuserdata/`, `*.xcuserstate`, `DerivedData/`, `build/`.
- `AGENTS.md` with: what the app is (one line), the scheme and simulator device, commands (build, test, preview via `asta-studio-ios:ios-preview`), rules (SwiftUI; tokens for colours and type; accessibility per `KB/platforms/ios/hig-checklist.md`; English in code and docs; talk to Anna in Ukrainian or English, never Russian), and a pointer: "Studio rules: ASTA Studio knowledge base."
- `CLAUDE.md`: `See @AGENTS.md`.
- `README.md`: one paragraph for people, how to open and run.
- Verify the build: `xcodebuild -list`, then `asta-studio-ios:ios-preview`.
- OpenSpec: run step 0 of `asta-studio-core:spec` (init with the `asta-studio` schema, fill `config.yaml` context from the brief).
- Commit: `chore: set up project with studio docs and openspec`.

## 4. GitHub (Anna + Claude)

Anna creates an empty repository on github.com (private, or public if the code is part of the portfolio; no README). Claude adds the remote and pushes (`asta-studio-core:save`).

## 5. Register

Project card `KB/projects/<repo>.md` (type `own-product`, platform `ios`, status `active`) and the registry row, via `asta-studio-core:kb`.

## 6. First change

The core flow becomes the first change: `asta-studio-core:explore` → `asta-studio-core:spec`. The open decisions from `KB/platforms/ios/README.md` (minimum iOS version, architecture, persistence) are made in this change's `design.md` and recorded as ADRs in the KB so the next app starts from them.

## Done when

- [ ] App builds and the first screenshot was shown; repo pushed; card exists; first change started.
