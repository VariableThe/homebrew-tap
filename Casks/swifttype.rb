cask "swifttype" do
  version "1.0.10"
  sha256 "9a0f7a3463552d14823c09d21d414dba85601eae06be9514c09ec364989c11f4"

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
