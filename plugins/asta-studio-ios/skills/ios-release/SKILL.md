---
name: ios-release
description: Prepare and guide a TestFlight upload or an App Store submission - run the release checklist, bump versions, draft listing texts and review notes, and walk Anna through the steps that need her Apple account. Use when Anna says "реліз", "release", "TestFlight", "в App Store", "submit for review", or the app was rejected by App Review.
---

# iOS release

Follow `KB/runbooks/ios-testflight-release.md` and check `KB/platforms/ios/release-checklist.md`. Apple's rules change: if something in the checklist looks outdated, check the current App Store Connect Help or App Review Guidelines before relying on it, and update the KB page.

## 1. Readiness report (Claude)

Go through the release checklist and report each item as done / missing / Anna to confirm. Check what can be checked in the repo:

- Bundle identifier, marketing version, build number (`xcodebuild -showBuildSettings -scheme <Scheme> | grep -E 'PRODUCT_BUNDLE_IDENTIFIER|MARKETING_VERSION|CURRENT_PROJECT_VERSION'`).
- App icon present in the asset catalog.
- `PrivacyInfo.xcprivacy` present if needed; purpose strings for every permission in use.
- Tests pass (`checks-runner` agent); screens pass the HIG checklist (latest `ios-preview` screenshots + `design-critic`).

## 2. Versions

Bump the build number (always) and the marketing version (new release). Commit: `chore(release): 1.2.0 (build 14)`; tag after upload succeeds: `v1.2.0`.

## 3. Upload (Anna)

Give the exact Xcode clicks from the runbook (Any iOS Device → Product → Archive → Distribute App → App Store Connect → Upload). Explain in one line why this step is hers (her Apple ID and signing).

## 4. Listing and review texts (Claude drafts)

In English (and other store languages if Anna wants; never Russian): name, subtitle, description, keywords, "What's New", review notes (with demo account details only as placeholders; Anna fills real ones in App Store Connect). Mark claims that need proof as `toConfirm`.

## 5. After the decision

- Approved: project card gets version, date and App Store link; save screenshots and a short recording to `docs/case-study/`; offer `asta-studio-core:case-study`.
- Rejected: copy the guideline number and reason into `KB/platforms/ios/release-checklist.md` (open questions → known rejection reasons), propose the fix as a quick fix or a change, then resubmit.

## Done when

- [ ] Build uploaded (and submitted if intended), versions tagged, card and checklist updated.
