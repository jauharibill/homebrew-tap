class Tokmon < Formula
  desc "Terminal dashboard and MCP server for AI token usage, cost and limits"
  homepage "https://tokmon.bill.web.id"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.4.3/tokmon_0.4.3_darwin_arm64.tar.gz"
      sha256 "684da505267d642eeacdae49048434b7762526b5056f79c4826dd39f15c59128"
    end
    on_intel do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.4.3/tokmon_0.4.3_darwin_amd64.tar.gz"
      sha256 "9de399bb81688f613eaa62e58b5894f8efc9bb525a25c0bfc818e711a4ac3219"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.4.3/tokmon_0.4.3_linux_arm64.tar.gz"
      sha256 "2d03b5585961837e37db0a8aa67868f643247ef1f464e79060f0d66eeebf0e87"
    end
    on_intel do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.4.3/tokmon_0.4.3_linux_amd64.tar.gz"
      sha256 "744f1d645f1028169c894fe4123382cbebe52590755e0a8c2c7a5bb28f052a21"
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
