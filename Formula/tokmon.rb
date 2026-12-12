class Tokmon < Formula
  desc "Terminal dashboard and MCP server for AI token usage, cost and limits"
  homepage "https://tokmon.bill.web.id"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.4.0/tokmon_0.4.0_darwin_arm64.tar.gz"
      sha256 "fd2343db0e69b549b080dd0cb3826b818e863dd1531dea800ab079ad5c18917b"
    end
    on_intel do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.4.0/tokmon_0.4.0_darwin_amd64.tar.gz"
      sha256 "9a407d5c864cff9d9c6490596f1ba69a5b4584cf638f30fb89e78176d05dd51c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.4.0/tokmon_0.4.0_linux_arm64.tar.gz"
      sha256 "77a7c045a49d7297dbe849d4226d545ff1f8ece162bb862e38f81393cd823e3e"
    end
    on_intel do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.4.0/tokmon_0.4.0_linux_amd64.tar.gz"
      sha256 "c5e1a1df234274b5b65b42b1b2db49d84ff2b0e2a3ca85ea5ea05bbc27d8828f"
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
