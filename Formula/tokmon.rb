class Tokmon < Formula
  desc "Terminal dashboard and MCP server for AI token usage, cost and limits"
  homepage "https://tokmon.bill.web.id"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.4.2/tokmon_0.4.2_darwin_arm64.tar.gz"
      sha256 "6bc37f04c20af188785bc3cea68d489b4a2dfd8ae2d91f809c2da1fb209d0628"
    end
    on_intel do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.4.2/tokmon_0.4.2_darwin_amd64.tar.gz"
      sha256 "b9ff216ed93d8ccfea458e536363f27f9ffcfd698022992e2abc8fe76cab98c9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.4.2/tokmon_0.4.2_linux_arm64.tar.gz"
      sha256 "6506e32b747f0f1f88272d5fa8ab567fad60be1b8bba16a9354a14ab202a5829"
    end
    on_intel do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.4.2/tokmon_0.4.2_linux_amd64.tar.gz"
      sha256 "4197ec4caae991aab7acad1484b6af26cb42f8540430d0500597681eae08af5b"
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
