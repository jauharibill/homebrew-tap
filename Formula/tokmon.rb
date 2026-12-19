class Tokmon < Formula
  desc "Terminal dashboard and MCP server for AI token usage, cost and limits"
  homepage "https://tokmon.bill.web.id"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.7.0/tokmon_0.7.0_darwin_arm64.tar.gz"
      sha256 "9f604d8aff9f0b1f6e52b15709197cae7efbdcc8e34561143dc4e5f07a51932d"
    end
    on_intel do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.7.0/tokmon_0.7.0_darwin_amd64.tar.gz"
      sha256 "2cbedfe95f4874c2afbb9eda39567139d305772137ab374c493a5f72da48d4d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.7.0/tokmon_0.7.0_linux_arm64.tar.gz"
      sha256 "e71df656e5a79be1d0079f7d83882483fe82923e96d1d6703f882a7fd06bcd79"
    end
    on_intel do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.7.0/tokmon_0.7.0_linux_amd64.tar.gz"
      sha256 "557238a821a79e36d93395889c5d5bf29d97eac93497030fdec8be3b487d9e5e"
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
