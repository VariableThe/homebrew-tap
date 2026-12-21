#!/usr/bin/env bash
set -euo pipefail

version="$1"
[[ "$(uname -m)" == arm64 ]]
package=variablethe/tap/disk-atlas
apps="$(mktemp -d "$RUNNER_TEMP/disk-atlas-install.XXXXXX")"
ruby -c Casks/disk-atlas.rb
if brew help trust >/dev/null 2>&1; then
  brew trust --cask "$package"
fi
brew fetch --cask "$package"
brew install --cask --appdir="$apps" "$package"
app="$apps/Disk Atlas.app"
if xattr -r "$app" | grep -F com.apple.quarantine; then
  echo 'The cask did not clear the quarantine flag.' >&2
  exit 1
fi
info="$app/Contents/Info.plist"
plutil -lint "$info"
test "$(/usr/libexec/PlistBuddy -c 'Print CFBundleIdentifier' "$info")" = com.variablethe.diskatlas
test "$(/usr/libexec/PlistBuddy -c 'Print CFBundleShortVersionString' "$info")" = "$version"
test "$(/usr/libexec/PlistBuddy -c 'Print LSMinimumSystemVersion' "$info")" = 15.0
exe="$(/usr/libexec/PlistBuddy -c 'Print CFBundleExecutable' "$info")"
[[ -n "$exe" && "$exe" == "${exe##*/}" ]]
test "$(lipo -archs "$app/Contents/MacOS/$exe")" = arm64
codesign --verify --strict --deep "$app"
if codesign -dv "$app" 2>&1 | grep -F 'Signature=adhoc' >/dev/null; then
  # Metadata audit only; no launch or change to Gatekeeper.
  brew audit --cask --except=signing "$package"
  echo 'Ad hoc signature and installation verified. Not notarized; launch not tested.'
else
  brew audit --cask "$package"
  xcrun stapler validate "$app"
  spctl --assess --type execute "$app"
  echo 'Notarized signature, Gatekeeper assessment and installation verified. Launch not tested.'
fi
