cask "lumaedge" do
  version "1.0.0"
  sha256 "0455b091484f723d779552330ed2b88e9e8e8e6207fbb5b9981848557655ff9e"

  url "https://github.com/VariableThe/LumaEdge/releases/download/v#{version}/LumaEdge.zip"
  name "LumaEdge"
  desc "Screen-edge lighting and virtual ring light"
  homepage "https://github.com/VariableThe/LumaEdge"

  depends_on macos: :sonoma

  app "LumaEdge.app"
  binary "#{appdir}/LumaEdge.app/Contents/MacOS/lumaedge"

  # The app is not notarized; without this macOS reports it as damaged.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/LumaEdge.app"]
  end
end
