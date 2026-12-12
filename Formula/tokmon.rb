class Tokmon < Formula
  desc "Terminal dashboard and MCP server for AI token usage, cost and limits"
  homepage "https://tokmon.bill.web.id"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.6.1/tokmon_0.6.1_darwin_arm64.tar.gz"
      sha256 "3a87e1c16e25b1543e7d9a76baa2d8a60c0d5c2518176d7b9ed72f991078aa79"
    end
    on_intel do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.6.1/tokmon_0.6.1_darwin_amd64.tar.gz"
      sha256 "9b6e6d130d960ee0b035a8d1d90a6380fcc6a6990a6b621de308ce4ab07371a4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.6.1/tokmon_0.6.1_linux_arm64.tar.gz"
      sha256 "92f72307ecbefba68539e932ab6a79c03b2ff2f54f75e5a1280221f659c92730"
    end
    on_intel do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.6.1/tokmon_0.6.1_linux_amd64.tar.gz"
      sha256 "1642afd83ccde46bb773166061a8faef1e573477809f6a0721b39637a75fd890"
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
