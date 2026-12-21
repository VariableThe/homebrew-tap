cask "papercache" do
  version "0.6.4"
  sha256 "19fe7c58c5cc8ec135e85cad8d5aa97d55ea1542980a067b022461a4e71cffe8"

  url "https://github.com/VariableThe/PaperCache/releases/download/v#{version}/PaperCache_aarch64.app.tar.gz"
  name "PaperCache"
  desc "Intelligent, minimalist markdown scratchpad"
  homepage "https://github.com/VariableThe/PaperCache"

  depends_on :macos
  depends_on arch: :arm64

  app "PaperCache.app"

  # The app is not notarized; without this macOS reports it as damaged.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/PaperCache.app"]
  end

  # Keep PaperCache's notes and app-support data on disk.
  zap trash: [
    "~/Library/Preferences/com.variablethe.papercache.plist",
    "~/Library/Saved Application State/com.variablethe.papercache.savedState"
  ]
end
