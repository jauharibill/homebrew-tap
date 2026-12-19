class Tokmon < Formula
  desc "Terminal dashboard and MCP server for AI token usage, cost and limits"
  homepage "https://tokmon.bill.web.id"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.10.1/tokmon_0.10.1_darwin_arm64.tar.gz"
      sha256 "46425165b3b71b9cd829c089ab77729ff26cffcf4d03b22fe8673622e9ddc52d"
    end
    on_intel do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.10.1/tokmon_0.10.1_darwin_amd64.tar.gz"
      sha256 "ad45a044420a8d1b118cb6586310acd0435b26fe9d9d0f3c0d513ffaf0549b84"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.10.1/tokmon_0.10.1_linux_arm64.tar.gz"
      sha256 "398c885e718d3dcccaa6820e0cd172d7f5c849677325fa8888d9b088c5553f25"
    end
    on_intel do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.10.1/tokmon_0.10.1_linux_amd64.tar.gz"
      sha256 "4559d7d73265cade41c599e72857dfd4a681ee41d71d4d1809837d79434acd1c"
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
