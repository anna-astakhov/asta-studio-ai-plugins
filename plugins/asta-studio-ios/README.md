# asta-studio-ios

iOS app workflow (SwiftUI, Xcode). Install together with `asta-studio-core`. Needs Xcode on the Mac.

## Install

```
/plugin marketplace add anna-astakhov/asta-studio-ai-plugins
/plugin install asta-studio-ios@asta-studio-ai-plugins
```

See the [marketplace README](../../README.md) for the full setup.

## Skills

| Skill | Use when |
|-------|----------|
| `ios-setup` | Starting a new app: idea → Xcode project → studio docs, OpenSpec, GitHub, project card |
| `ios-preview` | Build, run in the simulator, screenshots in light, dark and the largest text size |
| `ios-release` | TestFlight upload or App Store submission; after a rejection |

`ios-preview/preview.sh` drives `xcodebuild` and `xcrun simctl`. It is first exercised in the pilot project; fix it there if a step needs adjusting.

Design reviews use the `design-critic` agent from `asta-studio-core` with the screenshots.
