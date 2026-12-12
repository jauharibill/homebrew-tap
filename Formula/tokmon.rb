class Tokmon < Formula
  desc "Terminal dashboard and MCP server for AI token usage, cost and limits"
  homepage "https://tokmon.bill.web.id"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.6.0/tokmon_0.6.0_darwin_arm64.tar.gz"
      sha256 "b351a241235c9523df8cb2374b5428cdfe205c93041e0fd96e193f4e94b814a7"
    end
    on_intel do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.6.0/tokmon_0.6.0_darwin_amd64.tar.gz"
      sha256 "18ef236d0751097c38b1f68e09f706b2c0263007dbf9ba59301a0b34e3653b88"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.6.0/tokmon_0.6.0_linux_arm64.tar.gz"
      sha256 "eebd8c88470f2ed46ddd211463f5cecb532224f4c28c51e0db70a04b17f0f52e"
    end
    on_intel do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.6.0/tokmon_0.6.0_linux_amd64.tar.gz"
      sha256 "df0766f24a06baa37ef0f5cd1b487dac1dca07ae8f265c97c4846615baec13d6"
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
