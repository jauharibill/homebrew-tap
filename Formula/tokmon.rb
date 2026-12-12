class Tokmon < Formula
  desc "Terminal dashboard and MCP server for AI token usage, cost and limits"
  homepage "https://tokmon.bill.web.id"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.4.1/tokmon_0.4.1_darwin_arm64.tar.gz"
      sha256 "7e962ee7cbfcad7a4c676fc466e8a603c267507f088ff3e66ba10cc728ca4ddb"
    end
    on_intel do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.4.1/tokmon_0.4.1_darwin_amd64.tar.gz"
      sha256 "32c9d2fee99ca771ebaac979e0d4380d9d87d48feb201879b60d2225d7cbbabc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.4.1/tokmon_0.4.1_linux_arm64.tar.gz"
      sha256 "5f36075755bf2c7ea2fd3d6025550d89e2040f25cf7a314f4cf70b18c882af2c"
    end
    on_intel do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.4.1/tokmon_0.4.1_linux_amd64.tar.gz"
      sha256 "d5af942f0cbcdcfa6a5e270b70f565ae53fd4522319c5fc97db39e64dba88bf5"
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
