cask "aethercast" do
  arch arm: "aarch64", intel: "x64"

  version "5.0.0"
  sha256 arm:   "1a4905b557e3c21c6ab934fefe9648fd4b1a896205fc94d49b8e87c8c31c8012",
         intel: "ce0c37b45d4136b0604d889ac2c0bcf71cf9f1a56b9ae2cd5a118790810a3086"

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
