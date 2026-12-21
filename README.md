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
brew install --cask variablethe/tap/disk-atlas
```

| App | Purpose | Releases |
| --- | --- | --- |
| PaperCache | Markdown scratchpad (Apple silicon) | [PaperCache releases](https://github.com/VariableThe/PaperCache/releases) |
| Vinyl | Synchronized lyrics in the menu bar (Apple silicon, macOS 13+) | [Vinyl releases](https://github.com/VariableThe/Vinyl/releases) |
| Dimmer | Dimming overlay (macOS 14+, Apple silicon and Intel) | [Dimmer releases](https://github.com/VariableThe/Dimmer/releases) |
| LumaEdge | Screen-edge lighting (macOS 14+, Apple silicon and Intel) | [LumaEdge releases](https://github.com/VariableThe/LumaEdge/releases) |
| Image Color Extractor | Extract matching colors (macOS 15+, Apple silicon) | [Image Color Extractor releases](https://github.com/VariableThe/image-color-extractor/releases) |
| SwiftType | Local system-wide autocorrect (macOS 15+, Apple silicon) | [SwiftType releases](https://github.com/VariableThe/SwiftType/releases) |
| Disk Atlas | Read-only disk usage explorer (macOS 15+, Apple silicon) | [Disk Atlas releases](https://github.com/VariableThe/disk-atlas/releases) |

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

## How updates reach the tap

Each app's GitHub Releases are the source of truth. The **Sync releases** workflow checks every package in `packages.json` every six hours:

1. It finds the newest published stable `vX.Y.Z` release. Drafts and prereleases are ignored.
2. It downloads that tag's exact archive and compares it with the SHA-256 on GitHub and, where the app publishes one, the checksum file.
3. It opens one pull request that changes only the version and SHA-256.
4. It installs the package from that pull request on macOS 15 and checks the app's identity, version, architecture, signature and quarantine flag. It does not launch the app.
5. If everything passes, it merges the exact commit it tested.

If an asset is missing, a hash differs or the install fails, nothing is merged and Homebrew keeps serving the last verified version. The workflow run and the pull request show the failure. Failed updates are not retried on the schedule: run **Sync releases** by hand to retry, or publish a new version. To skip a version, close its pull request.

The workflow uses only this repository's own token. It needs **Settings → Actions → General → Allow GitHub Actions to create and approve pull requests**.

If a Viewfindrr release changes its Python dependencies, the install check fails until the formula's `resource` blocks are updated by hand.

To add a package, add its cask or formula and an entry in `packages.json`.
