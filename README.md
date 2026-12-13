# VariableThe Homebrew tap

Install the apps with Homebrew on macOS:

```sh
brew tap variablethe/tap
brew install --cask variablethe/tap/papercache
brew install --cask variablethe/tap/vinyl
```

| App | Purpose | Releases |
| --- | --- | --- |
| PaperCache | Markdown scratchpad (Apple silicon) | [PaperCache releases](https://github.com/VariableThe/PaperCache/releases) |
| Vinyl | Synchronized lyrics in the menu bar (Apple silicon, macOS 13+) | [Vinyl releases](https://github.com/VariableThe/Vinyl/releases) |

The tap uses versioned GitHub release archives with SHA-256 checksums. It does not change macOS security settings or remove quarantine metadata. A matching checksum verifies the downloaded bytes, not notarization.
