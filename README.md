# VariableThe Homebrew tap

Install the apps with Homebrew on macOS:

```sh
brew tap variablethe/tap
brew install --cask variablethe/tap/papercache
brew install --cask variablethe/tap/vinyl
brew install --cask variablethe/tap/dimmer
brew install --cask variablethe/tap/lumaedge
brew install --cask variablethe/tap/image-color-extractor
brew install --cask variablethe/tap/swifttype
```

| App | Purpose | Releases |
| --- | --- | --- |
| PaperCache | Markdown scratchpad (Apple silicon) | [PaperCache releases](https://github.com/VariableThe/PaperCache/releases) |
| Vinyl | Synchronized lyrics in the menu bar (Apple silicon, macOS 13+) | [Vinyl releases](https://github.com/VariableThe/Vinyl/releases) |
| Dimmer | Dimming overlay (macOS 14+, Apple silicon and Intel) | [Dimmer releases](https://github.com/VariableThe/Dimmer/releases) |
| LumaEdge | Screen-edge lighting (macOS 14+, Apple silicon and Intel) | [LumaEdge releases](https://github.com/VariableThe/LumaEdge/releases) |
| Image Color Extractor | Extract matching colors (macOS 15+, Apple silicon) | [Image Color Extractor releases](https://github.com/VariableThe/image-color-extractor/releases) |
| SwiftType | Local system-wide autocorrect (macOS 15+, Apple silicon) | [SwiftType releases](https://github.com/VariableThe/SwiftType/releases) |

## "App is damaged" on macOS

These apps are not notarized, so macOS may say an app "is damaged and can't be opened". The casks prevent this by running `xattr -cr` on the app after each install or upgrade, so you shouldn't see it. If you do, run the command yourself:

```sh
xattr -cr /Applications/PaperCache.app
```

For another app, replace `PaperCache.app` with its name. Quote paths that contain spaces, such as `"/Applications/Disk Atlas.app"`.

## Uninstalling PaperCache without deleting notes

Use `brew uninstall --cask variablethe/tap/papercache` without `--zap`. Back up the `~/.papercache` directory before uninstalling or reinstalling; it contains your Markdown notes and their assets. Older installs may still have removal instructions that include this folder, even after the tap is updated.

## Viewfindrr (source install)

On Apple silicon with macOS 15 or later, Homebrew assembles Viewfindrr locally from the pinned source release and its Python dependencies. It does not install a prebuilt Finder app.

```sh
brew install variablethe/tap/viewfindrr
viewfindrr
```

[Viewfindrr releases](https://github.com/VariableThe/viewfindrr/releases) · [Android companion setup](https://github.com/VariableThe/viewfindrr/tree/main/android)

The tap uses versioned GitHub release archives with SHA-256 checksums. Each cask clears the quarantine flag from its own app after install; no other macOS security settings change. A matching checksum verifies the downloaded bytes, not notarization.


## Disk Atlas

Once its cask pull request is merged, use `brew install --cask variablethe/tap/disk-atlas` on Apple Silicon with macOS 15 or later. The [release notes](https://github.com/VariableThe/disk-atlas/releases) state whether the app is notarized. Ad hoc builds are not notarized, so the cask clears the quarantine flag after install, as described above.

**Sync Disk Atlas** checks for a newer immutable package every six hours, or on manual dispatch. It verifies the exact archive and checksum, test-installs the package without launching it, and opens a cask update PR for review. This uses only the tap’s own GitHub Actions token. In this tap’s Actions settings, allow GitHub Actions to create pull requests. If GitHub holds checks for approval, approve them in the PR before merging. The workflow does not auto-merge, downgrade a cask, overwrite a manual edit or remove app data.
