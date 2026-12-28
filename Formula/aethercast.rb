class Aethercast < Formula
  desc "Open-source multi-source weather fusion CLI & interactive MCP App server (Rust/WASM, METAR assimilation, HRRR/AROME/UKMO)"
  homepage "https://gzynyu.github.io/aethercast/"
  version "5.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/GzyNYU/aethercast/releases/download/v#{version}/aethercast-cli-mcp-macos-arm64.tar.gz"
      sha256 "f6ba4fb2287605050752f368a68a85fb70d4b40faec5ba6eeb2a5af43c2cd6ad"
    end
    on_intel do
      url "https://github.com/GzyNYU/aethercast/releases/download/v#{version}/aethercast-cli-mcp-macos-x64.tar.gz"
      sha256 "a2e1165fed5a0972c0ae9baf75834b63db0c7b3ee2dda474eb7ba93677a85126"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/GzyNYU/aethercast/releases/download/v#{version}/aethercast-cli-mcp-linux-x64.tar.gz"
      sha256 "6dc8107aeb7bc84885a711af2c8a5a65e57d3fca73c469d9c73a7be5b7080e39"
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
