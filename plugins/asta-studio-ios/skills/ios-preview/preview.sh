#!/usr/bin/env bash
# Build an iOS app for the simulator, run it, and take screenshots in light, dark
# and the largest accessibility text size.
#
# Usage (from the app repo root):
#   bash preview.sh --scheme <Scheme> [--device "iPhone 16"] [--out docs/screenshots/<topic>] \
#                   [--project App.xcodeproj | --workspace App.xcworkspace] [--bundle-id com.example.app]
#
# Prints the paths of the screenshots it took. macOS with Xcode only.
set -euo pipefail

scheme=""; device="iPhone 16"; out=""; container=(); bundle_id=""
while [ $# -gt 0 ]; do
  case "$1" in
    --scheme) scheme="$2"; shift 2 ;;
    --device) device="$2"; shift 2 ;;
    --out) out="$2"; shift 2 ;;
    --project) container=(-project "$2"); shift 2 ;;
    --workspace) container=(-workspace "$2"); shift 2 ;;
    --bundle-id) bundle_id="$2"; shift 2 ;;
    *) echo "Unknown argument: $1" >&2; exit 2 ;;
  esac
done
[ -n "$scheme" ] || { echo "Missing --scheme (see: xcodebuild -list)" >&2; exit 2; }
[ -n "$out" ] || out="docs/screenshots/$(date +%Y%m%d-%H%M%S)"
mkdir -p "$out"

# Resolve the simulator UDID for the device name.
udid="$(xcrun simctl list devices available | grep -m1 -F "$device (" | grep -oE '[0-9A-F]{8}-[0-9A-F]{4}-[0-9A-F]{4}-[0-9A-F]{4}-[0-9A-F]{12}' || true)"
if [ -z "$udid" ]; then
  echo "No available simulator named '$device'. Available iPhones:" >&2
  xcrun simctl list devices available | grep -E 'iPhone' >&2 || true
  exit 1
fi

derived="build/DerivedData"
echo "Building $scheme for $device ..."
xcodebuild "${container[@]}" -scheme "$scheme" \
  -destination "platform=iOS Simulator,id=$udid" \
  -derivedDataPath "$derived" -quiet build

app="$(find "$derived/Build/Products" -maxdepth 2 -name '*.app' -path '*iphonesimulator*' | head -1)"
[ -n "$app" ] || { echo "Built app not found under $derived" >&2; exit 1; }
if [ -z "$bundle_id" ]; then
  bundle_id="$(/usr/libexec/PlistBuddy -c 'Print CFBundleIdentifier' "$app/Info.plist")"
fi

xcrun simctl boot "$udid" 2>/dev/null || true
xcrun simctl bootstatus "$udid" -b >/dev/null
open -a Simulator --args -CurrentDeviceUDID "$udid" 2>/dev/null || true
xcrun simctl install "$udid" "$app"

shoot() { # name appearance content_size
  xcrun simctl ui "$udid" appearance "$2"
  xcrun simctl ui "$udid" content_size "$3"
  xcrun simctl terminate "$udid" "$bundle_id" 2>/dev/null || true
  xcrun simctl launch "$udid" "$bundle_id" >/dev/null
  sleep 3
  xcrun simctl io "$udid" screenshot "$out/$1.png" >/dev/null
  echo "$out/$1.png"
}

shoot light light large
shoot dark dark large
shoot largest-text light accessibility-extra-extra-extra-large

# Leave the simulator in its default state.
xcrun simctl ui "$udid" appearance light
xcrun simctl ui "$udid" content_size large
