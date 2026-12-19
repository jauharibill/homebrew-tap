class Tokmon < Formula
  desc "Terminal dashboard and MCP server for AI token usage, cost and limits"
  homepage "https://tokmon.bill.web.id"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.8.1/tokmon_0.8.1_darwin_arm64.tar.gz"
      sha256 "7720bb9410a93ac057b97a7270353e35a877ca0b17bb2a6b76f7f0ded248ba11"
    end
    on_intel do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.8.1/tokmon_0.8.1_darwin_amd64.tar.gz"
      sha256 "19386b68b2ad66d4f7f1be80d03f2fe02018feb7a3ed1614089ee809fb03f174"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.8.1/tokmon_0.8.1_linux_arm64.tar.gz"
      sha256 "0ef20601793d5c994b4e4c0f8b65d2b415cedb62e6f85dab8a35ae68fe8016ba"
    end
    on_intel do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.8.1/tokmon_0.8.1_linux_amd64.tar.gz"
      sha256 "5bee3decb0933da79b57d31071b8e0455eb6d378f2b0a69910c7a00f14440dff"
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
