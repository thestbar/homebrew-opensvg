cask "opensvg" do
  version "0.2.1"
  sha256 "06908f6d8f7b534c1f659f8a21c419c622c781ee2f3f50145a28ad58506fa50f"

  url "https://github.com/thestbar/opensvg/releases/download/v#{version}/OpenSVG_#{version}_aarch64.dmg"
  name "OpenSVG"
  desc "Lightweight SVG editor, optimizer, and PNG/JPEG exporter"
  homepage "https://github.com/thestbar/opensvg"

  depends_on macos: :catalina
  depends_on arch: :arm64

  app "OpenSVG.app"
  binary "#{appdir}/OpenSVG.app/Contents/MacOS/opensvg"

  zap trash: [
    "~/Library/Application Support/com.opensvg.app",
    "~/Library/Preferences/com.opensvg.app.plist",
    "~/Library/Saved Application State/com.opensvg.app.savedState",
  ]
end
