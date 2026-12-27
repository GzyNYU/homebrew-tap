cask "aethercast" do
  arch arm: "aarch64", intel: "x64"

  version "4.2.0"
  sha256 arm:   "605d6dda9b5e24aab33f7d383d6bbcd63912dcaf64d3034d6601a477003b3758",
         intel: "c2156da74607a676601e4cbde8bad715ba933a282571ee3b21eca8fb307961cd"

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
