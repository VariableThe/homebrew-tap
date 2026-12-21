cask "lumaedge" do
  version "1.0.1"
  sha256 "f27a637cd7ffdb84a5fc19d44c6c50388f2f586042fc0af9487fc2333d541db9"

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
