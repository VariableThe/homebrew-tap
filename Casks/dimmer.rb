cask "dimmer" do
  version "0.1.0"
  sha256 "ac19016c107d8a6e0f76456ebeca46252167090f3b7568954c474eeb76870ec9"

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
