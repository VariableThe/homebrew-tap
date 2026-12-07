cask "papercache" do
  arch arm: "aarch64", intel: "x64"

  version "0.6.0"
  sha256 arm:   "94c0015ef9e17b1030a6ae5853cf09d0d578f45a379ddcda7f1350fcbf89fdf3"

  url "https://github.com/VariableThe/PaperCache/releases/download/v0.6.0/PaperCache_aarch64.app.tar.gz"
  name "PaperCache"
  desc "Intelligent, minimalist markdown scratchpad"
  homepage "https://github.com/VariableThe/PaperCache"

  app "PaperCache.app"

  postflight do
    system_command "xattr",
                   args: ["-cr", "#{appdir}/PaperCache.app"],
                   sudo: false
  end

  zap trash: [
    "~/.papercache",
    "~/Library/Application Support/PaperCache",
    "~/Library/Preferences/com.variablethe.papercache.plist",
    "~/Library/Saved Application State/com.variablethe.papercache.savedState"
  ]
end
