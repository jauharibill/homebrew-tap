class Tokmon < Formula
  desc "Terminal dashboard and MCP server for AI token usage, cost and limits"
  homepage "https://tokmon.bill.web.id"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.11.0/tokmon_0.11.0_darwin_arm64.tar.gz"
      sha256 "db3726bc124594be3af805c4440665e960e6c30db189fc1b2935b1a68f7cc3fd"
    end
    on_intel do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.11.0/tokmon_0.11.0_darwin_amd64.tar.gz"
      sha256 "9ebe405d11dc7d7ca2cd5dc452c7bf7b5512d5f45691bedeede5a73ad18b5040"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.11.0/tokmon_0.11.0_linux_arm64.tar.gz"
      sha256 "9ea0b4de1b774cd4c4aab9f861c7d96271ecc5f2e2aa49cad4b7a0bcd25ccf34"
    end
    on_intel do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.11.0/tokmon_0.11.0_linux_amd64.tar.gz"
      sha256 "f90126b27b98eafeb8caa4e92e6458d38e450af16731090bfb84e4e15a1d16f7"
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
