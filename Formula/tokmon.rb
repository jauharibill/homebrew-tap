class Tokmon < Formula
  desc "Terminal dashboard and MCP server for AI token usage, cost and limits"
  homepage "https://tokmon.bill.web.id"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.10.0/tokmon_0.10.0_darwin_arm64.tar.gz"
      sha256 "dbf565adf10e3d581d01f73b6d27097029470bec468858e32ac6e02b6d4e74ce"
    end
    on_intel do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.10.0/tokmon_0.10.0_darwin_amd64.tar.gz"
      sha256 "504c8d8d826e08380135c1d34d54b21845004c83e6fcbed1b6296edb8e75fc28"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.10.0/tokmon_0.10.0_linux_arm64.tar.gz"
      sha256 "5ec846711c8a44a8cc7463913afab2fea41bd4b13fd2048591f4ee7866134172"
    end
    on_intel do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.10.0/tokmon_0.10.0_linux_amd64.tar.gz"
      sha256 "fa0568743cc2dadcf6ea6fefc1a94157715d8ee329b3d752096500ede1bccf49"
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
