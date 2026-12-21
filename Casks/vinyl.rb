cask "vinyl" do
  version "1.2.11"
  sha256 "99eb13e97a108b69a3cff272314be18be9a784a4643caaca9cdbdbcf70d401b9"
  url "https://github.com/VariableThe/Vinyl/releases/download/v#{version}/Vinyl.zip"
  name "Vinyl"
  desc "Native, lightweight macOS menu bar app for synchronized music lyrics"
  homepage "https://github.com/VariableThe/Vinyl"

  depends_on macos: :ventura
  depends_on arch: :arm64

  app "Vinyl.app"

  # The app is not notarized; without this macOS reports it as damaged.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Vinyl.app"]
  end

  zap trash: [
    "~/Library/Caches/com.aditya.Vinyl",
    "~/Library/Preferences/com.aditya.Vinyl.plist",
  ]
end
