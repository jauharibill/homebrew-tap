class Tokmon < Formula
  desc "Terminal dashboard and MCP server for AI token usage, cost and limits"
  homepage "https://tokmon.bill.web.id"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.8.0/tokmon_0.8.0_darwin_arm64.tar.gz"
      sha256 "5f1ccead7bf2fe2006d3035446645231e53683cfd6a6395cf02ecbf3a9e290c2"
    end
    on_intel do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.8.0/tokmon_0.8.0_darwin_amd64.tar.gz"
      sha256 "49a06aa8399176b212ec6f0054975ec828fddf8d649c6eaf4d3a7d5a837aed95"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.8.0/tokmon_0.8.0_linux_arm64.tar.gz"
      sha256 "8d7aefba6dc4f699224f62043f281e21a26c32e610e77d2e53b5d5b3aa7ae944"
    end
    on_intel do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.8.0/tokmon_0.8.0_linux_amd64.tar.gz"
      sha256 "3a2138a72856aed593c328fe346fa3af1a47e6e5dc754b6fcd8fd299082943c0"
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
