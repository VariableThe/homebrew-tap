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

## Uninstalling PaperCache without deleting notes

Use `brew uninstall --cask variablethe/tap/papercache` without `--zap`. Back up the `~/.papercache` directory before uninstalling or reinstalling; it contains your Markdown notes and their assets. Older installs may still have removal instructions that include this folder, even after the tap is updated.

## Viewfindrr (source install)

On Apple silicon with macOS 15 or later, Homebrew assembles Viewfindrr locally from the pinned source release and its Python dependencies. It does not install a prebuilt Finder app.

```sh
brew install variablethe/tap/viewfindrr
viewfindrr
```

[Viewfindrr releases](https://github.com/VariableThe/viewfindrr/releases) · [Android companion setup](https://github.com/VariableThe/viewfindrr/tree/main/android)

The tap uses versioned GitHub release archives with SHA-256 checksums. It does not change macOS security settings or remove quarantine metadata. A matching checksum verifies the downloaded bytes, not notarization.