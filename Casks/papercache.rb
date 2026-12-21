cask "papercache" do
  arch arm: "aarch64"

  version "0.6.3"
  sha256 arm:   "02a5bc2b7d96def4d4c5bd5328fcb6d0cf1ae2d82af22230a1d3a8937cacd0ed"

  url "https://github.com/VariableThe/PaperCache/releases/download/v0.6.3/PaperCache_aarch64.app.tar.gz"
  name "PaperCache"
  desc "Intelligent, minimalist markdown scratchpad"
  homepage "https://github.com/VariableThe/PaperCache"

  depends_on :macos
  depends_on arch: :arm64

  app "PaperCache.app"

  # Keep PaperCache's notes and app-support data on disk.
  zap trash: [
    "~/Library/Preferences/com.variablethe.papercache.plist",
    "~/Library/Saved Application State/com.variablethe.papercache.savedState"
  ]
end
