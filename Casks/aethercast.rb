cask "aethercast" do
  arch arm: "aarch64", intel: "x64"

  version "2.4.0"
  sha256 arm:   "996eb16bf20f3bc787648499b25047216a24610486edf84be8b8fbc1b3af7709",
         intel: "1d46446e7e25b4b1b14eccfd213cfa11d857e589e721278c1777be5f4aba817a"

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
