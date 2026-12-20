cask "papercache" do
  arch arm: "aarch64"

  version "0.6.2"
  sha256 arm:   "a9c598f36a62f1d264c50ead91ff3d974ef365d4588b665d55495149029d642b"

  url "https://github.com/VariableThe/PaperCache/releases/download/v0.6.2/PaperCache_aarch64.app.tar.gz"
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
