class Tokmon < Formula
  desc "Terminal dashboard and MCP server for AI token usage, cost and limits"
  homepage "https://tokmon.bill.web.id"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.9.0/tokmon_0.9.0_darwin_arm64.tar.gz"
      sha256 "661ce0e8f09c586a1e37f2a48c59d10dfd09bfba420ca23ee2cc2a07f9963c8e"
    end
    on_intel do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.9.0/tokmon_0.9.0_darwin_amd64.tar.gz"
      sha256 "8a0978be6f1555d71a2100d9b2401436b2ac16195dee45f7b1e75d3ef34598fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.9.0/tokmon_0.9.0_linux_arm64.tar.gz"
      sha256 "875e0c839b22c024b419b05ecc65bbb6480527f37dab8d4121daeb35ce1be763"
    end
    on_intel do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.9.0/tokmon_0.9.0_linux_amd64.tar.gz"
      sha256 "11d8d5e4f6e09c2b7f5a11d566561ca3e36c465cde259948f7e5c80fabb9448c"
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
