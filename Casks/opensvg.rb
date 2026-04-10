cask "opensvg" do
  version "0.2.0"
  sha256 "eb683d52149648b412f62a61bdaa48cbbbaeac76551ca72d89ac6c9ac92429c0"

  url "https://github.com/thestbar/opensvg/releases/download/v#{version}/OpenSVG_#{version}_aarch64.dmg"
  name "OpenSVG"
  desc "Lightweight SVG editor, optimizer, and PNG/JPEG exporter"
  homepage "https://github.com/thestbar/opensvg"

  depends_on macos: ">= :catalina"
  depends_on arch: :arm64

  app "OpenSVG.app"

  binary "#{appdir}/OpenSVG.app/Contents/MacOS/opensvg"

  zap trash: [
    "~/Library/Application Support/com.opensvg.app",
    "~/Library/Preferences/com.opensvg.app.plist",
    "~/Library/Saved Application State/com.opensvg.app.savedState",
  ]
end
