cask "disk-atlas" do
  version "0.4.6"
  sha256 "b705d735f5ddbff823f9da670e20451d6b0ad65aa7cc4e60dd21244b867accc5"

  url "https://github.com/VariableThe/disk-atlas/releases/download/v#{version}/Disk-Atlas-macos-arm64.zip"
  name "Disk Atlas"
  desc "Read-only disk usage explorer"
  homepage "https://github.com/VariableThe/disk-atlas"

  depends_on macos: :sequoia
  depends_on arch: :arm64

  app "Disk Atlas.app"

  # The app is not notarized; without this macOS reports it as damaged.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Disk Atlas.app"]
  end
end
