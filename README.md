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

The tap uses versioned GitHub release archives with SHA-256 checksums. It does not change macOS security settings or remove quarantine metadata. A matching checksum verifies the downloaded bytes, not notarization.
