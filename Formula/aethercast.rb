class Aethercast < Formula
  desc "Open-source multi-source weather fusion CLI & interactive MCP App server (Rust/WASM, METAR assimilation, HRRR/AROME/UKMO)"
  homepage "https://gzynyu.github.io/aethercast/"
  version "5.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/GzyNYU/aethercast/releases/download/v#{version}/aethercast-cli-mcp-macos-arm64.tar.gz"
      sha256 "3002410d0ded2fb24718c7a6a23d542207fa0c97dc5123424e8893e02ec7c7b3"
    end
    on_intel do
      url "https://github.com/GzyNYU/aethercast/releases/download/v#{version}/aethercast-cli-mcp-macos-x64.tar.gz"
      sha256 "483ea5c038ec1d817aa5d76991a5f1fac6d9db29875b8740731ffd54e58d0832"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/GzyNYU/aethercast/releases/download/v#{version}/aethercast-cli-mcp-linux-x64.tar.gz"
      sha256 "e70d8b106aff3feb7a559ee902098c62dbcbcc910275bd74081c6111784eb5b4"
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
