cask "image-color-extractor" do
  version "1.0.1"
  sha256 "fde415b69555b8a750a9fd4288436fa31df6ec324c16fea29533d74366846ef2"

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
