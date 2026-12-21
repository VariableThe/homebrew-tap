cask "dimmer" do
  version "0.1.1"
  sha256 "c610e3bbeb2d4149aa5248bd66dc3043a215c92bda8fe02b10efe770f0a336db"

  url "https://github.com/VariableThe/Dimmer/releases/download/v#{version}/Dimmer.zip"
  name "Dimmer"
  desc "Content-aware dimming overlay for the built-in display"
  homepage "https://github.com/VariableThe/Dimmer"

  depends_on macos: :sonoma

  app "Dimmer.app"

  # The app is not notarized; without this macOS reports it as damaged.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Dimmer.app"]
  end
end
