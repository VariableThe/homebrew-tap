cask "swifttype" do
  version "1.0.9"
  sha256 "cbb7ecadd12ff10713825fe9357eb765acf99ae1767b890272995d20a1c6d41c"

  url "https://github.com/VariableThe/SwiftType/releases/download/v#{version}/SwiftType.zip"
  name "SwiftType"
  desc "Offline system-wide autocorrect"
  homepage "https://github.com/VariableThe/SwiftType"

  depends_on macos: :sequoia
  depends_on arch: :arm64

  app "SwiftType.app"

  # The app is not notarized; without this macOS reports it as damaged.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/SwiftType.app"]
  end
end
