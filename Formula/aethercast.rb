class Aethercast < Formula
  desc "Open-source multi-source weather fusion CLI & interactive MCP App server (Rust/WASM, METAR assimilation, HRRR/AROME/UKMO)"
  homepage "https://gzynyu.github.io/aethercast/"
  version "4.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/GzyNYU/aethercast/releases/download/v#{version}/aethercast-cli-mcp-macos-arm64.tar.gz"
      sha256 "0f6b3baaab14846828f2fd8de795e6db7ea455a5d0dbc3100d3fa3f1658f9370"
    end
    on_intel do
      url "https://github.com/GzyNYU/aethercast/releases/download/v#{version}/aethercast-cli-mcp-macos-x64.tar.gz"
      sha256 "3a0654993414c2193675adc5154d3396ec79f98561c6d21fffe2d8b65126e24e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/GzyNYU/aethercast/releases/download/v#{version}/aethercast-cli-mcp-linux-x64.tar.gz"
      sha256 "a0078429af2515dd5f9fb040b802d7dad9bd649a13716bb4913a508417b09fa2"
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
