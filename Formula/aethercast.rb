class Aethercast < Formula
  desc "Open-source multi-source weather fusion CLI & interactive MCP App server (Rust/WASM, METAR assimilation, HRRR/AROME/UKMO)"
  homepage "https://gzynyu.github.io/aethercast/"
  version "5.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/GzyNYU/aethercast/releases/download/v#{version}/aethercast-cli-mcp-macos-arm64.tar.gz"
      sha256 "06932504179938aecdea50dfaf413a5415d8da6ce64c24d53f4b39284b941235"
    end
    on_intel do
      url "https://github.com/GzyNYU/aethercast/releases/download/v#{version}/aethercast-cli-mcp-macos-x64.tar.gz"
      sha256 "fdc6dc8f5749f9f91c9fc854d7cc4cc8caf0c0f4c3efd0c8cc1cf0b000bd5644"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/GzyNYU/aethercast/releases/download/v#{version}/aethercast-cli-mcp-linux-x64.tar.gz"
      sha256 "0e590d264ea1567d4eabafca51fa1791c1e5cecf692e64320355302ab8d4be09"
    end
  end

  def install
    bin.install "aethercast"
    bin.install "aethercast-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aethercast --version")
  end
end
