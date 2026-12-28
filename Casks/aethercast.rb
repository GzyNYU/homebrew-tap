cask "aethercast" do
  arch arm: "aarch64", intel: "x64"

  version "5.1.0"
  sha256 arm:   "d6954097d9b8fdd97ab0faf1fafa149e387c0f62d2bc789df61e8f2939aa31c0",
         intel: "bcc253dc13ec6e7950a20237fb62535e5c645287ef1147b5570933d840b127cf"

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
