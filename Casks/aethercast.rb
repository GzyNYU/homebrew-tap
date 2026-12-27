cask "aethercast" do
  arch arm: "aarch64", intel: "x64"

  version "4.0.0"
  sha256 arm:   "625c3634d7da64748e6f5e4e34de33da946d71cfdfd917f2ee53a9b31a7dcc28",
         intel: "0225888417430f865279ba4dca5519765ba1281ffcd86ca874b11790944366c3"

  url "https://github.com/GzyNYU/aethercast/releases/download/v#{version}/AetherCast_#{version}_#{arch}.dmg"
  name "AetherCast"
  desc "Open-source multi-source weather fusion, 51-member ENS & ERA5 backtesting"
  homepage "https://gzynyu.github.io/aethercast/"

  depends_on macos: ">= :big_sur"

  app "AetherCast.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/AetherCast.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/aethercast",
    "~/Library/Application Support/com.aethercast.weathervisualizer",
    "~/Library/Caches/com.aethercast.weathervisualizer",
    "~/Library/Preferences/com.aethercast.weathervisualizer.plist",
  ]
end
