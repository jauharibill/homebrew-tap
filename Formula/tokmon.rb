class Tokmon < Formula
  desc "Terminal dashboard and MCP server for AI token usage, cost and limits"
  homepage "https://tokmon.bill.web.id"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.5.0/tokmon_0.5.0_darwin_arm64.tar.gz"
      sha256 "d9534b3492ad8f9b0d54be320867935f8ae208628cae85be1b0f7f60a6b3be1b"
    end
    on_intel do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.5.0/tokmon_0.5.0_darwin_amd64.tar.gz"
      sha256 "bcf0a59329ec40fbe8110d15b2bb1683518f7094348e979f2f3a37ce4fd68c1a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.5.0/tokmon_0.5.0_linux_arm64.tar.gz"
      sha256 "47efb4d83a39058c99390c9375851890311e62639a380c26bac4375ecd382226"
    end
    on_intel do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.5.0/tokmon_0.5.0_linux_amd64.tar.gz"
      sha256 "8cdcdb7eb800b2050acf61bb45d73a3b5a41071f0167c8d5cf5322dbee886606"
    end
  end

  def install
    bin.install "tokmon"
  end

  def caveats
    <<~EOS
      Run `tokmon` for the dashboard. To let agents use it over MCP:
        claude mcp add -s user tokmon -- #{opt_bin}/tokmon mcp
      Guide: https://github.com/jauharibill/tokmon/blob/main/docs/MCP.md
    EOS
  end

  test do
    assert_match "tokmon v#{version}", shell_output("#{bin}/tokmon version")
    assert_match "claude-code", shell_output("#{bin}/tokmon sources")
  end
end
