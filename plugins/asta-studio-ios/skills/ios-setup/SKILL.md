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
- Checks (`KB/decisions/0008-ios-ci-self-hosted.md`): `tools/check.sh` (key-decision greps → core tests → iOS build → UI states; `--quick`, `--changed`, `--ui`, UI tests on one simulator), `.githooks/pre-commit` running `--quick` (`git config core.hooksPath .githooks`), `.github/workflows/checks.yml` on `[self-hosted, macOS]` running `--changed`. Copy Lehit's and trim.
- If the mechanics are still open, lay out the package per `KB/decisions/0007-ios-library-and-mechanics.md`: a library core module, one module per mechanic, a store module; two stores, mechanics refer to library records by ID.
- Commit: `chore: set up project with studio docs and openspec`.

## 4. GitHub (Anna + Claude)

Anna creates an empty repository on github.com (private; no README). Claude adds the remote and pushes (`asta-studio-core:save`).

## 5. CI runner (Anna)

Guide Anna through `KB/runbooks/github-self-hosted-runner-mac.md` (she pastes the token only into Terminal), then install the nightly full gate.

## 6. Register

Project card `KB/projects/<repo>.md` (type `own-product`, platform `ios`, status `active`) and the registry row, via `asta-studio-core:kb`.

## 7. First change

The core flow becomes the first change: `asta-studio-core:explore` → `asta-studio-core:spec`. Start from the decided defaults in `KB/platforms/ios/README.md`; anything still open there is decided in this change's `design.md` and recorded as an ADR in the KB.

## Done when

- [ ] App builds and the first screenshot was shown; repo pushed; a PR shows a green `checks` run; card exists; first change started.
