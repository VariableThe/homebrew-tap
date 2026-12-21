#!/usr/bin/env bash
# Installs one package from the tapped checkout and checks it. Never launches a
# cask's app. Meant for an Apple silicon CI runner: it leaves packages installed.
set -euo pipefail

name="$1"
package="variablethe/tap/$name"
field() { jq -er --arg name "$name" --arg key "$1" '.[$name] | .[$key] // ""' packages.json; }
file="$(field file)"
ruby -c "$file"

if [[ "$file" == Formula/* ]]; then
  if brew help trust >/dev/null 2>&1; then brew trust --formula "$package"; fi
  brew install --build-from-source "$package"
  brew test "$package"
  exit 0
fi

if brew help trust >/dev/null 2>&1; then brew trust --cask "$package"; fi
version="$(sed -n 's/^  version "\([0-9.]*\)"$/\1/p' "$file")"
apps="$(mktemp -d "${RUNNER_TEMP:?}/$name.XXXXXX")"
# The apps are ad hoc signed, so skip Homebrew's notarization audit.
brew audit --cask --except=signing "$package"
brew install --cask --appdir="$apps" "$package"

app="$apps/$(field app)"
info="$app/Contents/Info.plist"
plist() { plutil -extract "$1" raw "$info"; }
plutil -lint "$info"
test "$(plist CFBundleIdentifier)" = "$(field bundleId)"
test "$(plist CFBundleShortVersionString)" = "$version"
minimum="$(field minimumSystem)"
if [[ -n "$minimum" ]]; then test "$(plist LSMinimumSystemVersion)" = "$minimum"; fi
executable="$app/Contents/MacOS/$(plist CFBundleExecutable)"
test -x "$executable"
archs="$(lipo -archs "$executable" | tr ' ' '\n' | sort | xargs)"
test "$archs" = "$(field archs)"
if xattr -r "$app" | grep -F com.apple.quarantine; then
  echo "$name is still quarantined after install." >&2
  exit 1
fi
if [[ "$version" == "$(field unsealedVersion)" ]]; then
  echo "Skipping the signature check: $name $version predates whole-app signing."
else
  codesign --verify --strict --deep "$app"
fi
echo "Verified $name $version. The app was not launched."
