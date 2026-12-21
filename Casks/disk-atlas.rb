cask "disk-atlas" do
  version "0.4.5"
  sha256 "cc71d599c85fc5e193779d2d33f9a2f51a3761a8e4783b40509950a91d9ef256"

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
