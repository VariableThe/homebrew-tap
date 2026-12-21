cask "image-color-extractor" do
  version "1.0.0"
  sha256 "a9d21e6eb72612b01000c8bc4e2a1d54751462916da9195441cd1ba27b6e8933"

  url "https://github.com/VariableThe/image-color-extractor/releases/download/v#{version}/Image-Color-Extractor-macos-arm64.zip"
  name "Image Color Extractor"
  desc "Extract image pixels near a chosen color"
  homepage "https://github.com/VariableThe/image-color-extractor"

  depends_on macos: :sequoia
  depends_on arch: :arm64

  app "Image Color Extractor.app"

  # The app is not notarized; without this macOS reports it as damaged.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Image Color Extractor.app"]
  end
end
