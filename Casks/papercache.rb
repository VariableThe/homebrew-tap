cask "papercache" do
  arch arm: "aarch64", intel: "x64"

  version "0.6.1"
  sha256 arm:   "1761deb134dda8a8e074b6df57c971dd22651317203bc7c62d36af6c411df344"

  url "https://github.com/VariableThe/PaperCache/releases/download/v0.6.1/PaperCache_aarch64.app.tar.gz"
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
