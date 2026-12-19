class Tokmon < Formula
  desc "Terminal dashboard and MCP server for AI token usage, cost and limits"
  homepage "https://tokmon.bill.web.id"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.10.2/tokmon_0.10.2_darwin_arm64.tar.gz"
      sha256 "a0ce9c3501a9de77723096cd0435e59c99709fdce051b26e7af5df25ac87739b"
    end
    on_intel do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.10.2/tokmon_0.10.2_darwin_amd64.tar.gz"
      sha256 "248fafd853282a4ce72faaa8eac276b6fc9faa5d79c27e9f08d690e84a4f71d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.10.2/tokmon_0.10.2_linux_arm64.tar.gz"
      sha256 "dc27b9f8dd9f13c819b0dd8fd181ea4ebc0f99d5a0ceb212388fd0bb671ba746"
    end
    on_intel do
      url "https://github.com/jauharibill/tokmon/releases/download/v0.10.2/tokmon_0.10.2_linux_amd64.tar.gz"
      sha256 "0aa24a5dbf444a0cc37251ab1ab950d02a5ab5b9187535ca8222b54abd0d0fdb"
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
