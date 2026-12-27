class Aethercast < Formula
  desc "Open-source 7-source weather fusion CLI & MCP v2 server (Rust/WASM, CQR, 51-member ENS)"
  homepage "https://gzynyu.github.io/aethercast/"
  version "4.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/GzyNYU/aethercast/releases/download/v#{version}/aethercast-cli-mcp-macos-arm64.tar.gz"
      sha256 "454d713f763a5bef9eddf64410848464f73a35c4e55ebb5c24e29ffae79978cf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/GzyNYU/aethercast/releases/download/v#{version}/aethercast-cli-mcp-linux-x64.tar.gz"
      sha256 "fd2a2e067c362b5369dec87465cf77913439906341c81fea0e08c68d19308bad"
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
