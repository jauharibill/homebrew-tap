class Tokmon < Formula
  desc "Terminal dashboard and MCP server for AI token usage, cost and limits"
  homepage "https://tokmon.bill.web.id"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.7.1/tokmon_0.7.1_darwin_arm64.tar.gz"
      sha256 "bf652a30f40285ce06cb215dac606e39705c2de6fe55ee848ef2f068d3064e97"
    end
    on_intel do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.7.1/tokmon_0.7.1_darwin_amd64.tar.gz"
      sha256 "b5ff6e4e31cbcaff445a58bec20dd13c4d80b2344e0ea7b45172ca3ee3f1fd73"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.7.1/tokmon_0.7.1_linux_arm64.tar.gz"
      sha256 "8ad624c950c265dae65f7369dbe07a51a5abeeb04f45d888ad55a213b8e4e63f"
    end
    on_intel do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.7.1/tokmon_0.7.1_linux_amd64.tar.gz"
      sha256 "6163d02c2928b8cd57cd655ceb2965ebab6e811fd27f8c9be0a79f3ca0d6bf92"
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
