class Aswap < Formula
  desc "Move a Claude Code session to your next account when one hits its usage limit"
  homepage "https://github.com/jauharibill/aswap"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.2.0/aswap_0.2.0_darwin_arm64.tar.gz"
      sha256 "c0814e5fe0c91b14279c2921656ab0312b76b9cda7a9aed4d717b43c07abcaa2"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.2.0/aswap_0.2.0_darwin_amd64.tar.gz"
      sha256 "370dfcb3fa61f5cef6359d7627247b6aec1202fa8d6015532a85efe9fec70dfe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.2.0/aswap_0.2.0_linux_arm64.tar.gz"
      sha256 "7142658092b2f6e116a18ddd0e1e8b41d4a4ee26d3e2af3955893259c74e1c74"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.2.0/aswap_0.2.0_linux_amd64.tar.gz"
      sha256 "2e35eca891c356cc132c7a9e4c6b6fa1625847888532b13236a7b1890e8b841e"
    end
  end

  def install
    bin.install "aswap"
  end

  def caveats
    <<~EOS
      aswap runs Claude Code (`claude`), which must be installed separately.
      Get started:
        aswap init           # your current login becomes profile "main"
        aswap add <name>     # add another of your own accounts
        aswap run            # use instead of `claude`
    EOS
  end

  test do
    ENV["ASWAP_NO_UPDATE_CHECK"] = "1"
    assert_match "aswap v#{version}", shell_output("#{bin}/aswap version")
    assert_match "aswap run", shell_output("#{bin}/aswap help")
  end
end
