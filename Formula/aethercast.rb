class Aethercast < Formula
  desc "Open-source 7-source weather fusion CLI & MCP v2 server (Rust/WASM, CQR, 51-member ENS)"
  homepage "https://gzynyu.github.io/aethercast/"
  version "4.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/GzyNYU/aethercast/releases/download/v#{version}/aethercast-cli-mcp-macos-arm64.tar.gz"
      sha256 "c0aafa3cb84c8dc67fb4565a473ba5db7f806f65929f3ec43ee20885cee37245"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/GzyNYU/aethercast/releases/download/v#{version}/aethercast-cli-mcp-linux-x64.tar.gz"
      sha256 "ead43d24b180aa87787486554c147b39422832013cd078e369de29cbc74892c2"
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
