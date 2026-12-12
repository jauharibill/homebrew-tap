class Aswap < Formula
  desc "Move a coding-agent session to your next account when one hits its usage limit"
  homepage "https://github.com/jauharibill/aswap"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.3.0/aswap_0.3.0_darwin_arm64.tar.gz"
      sha256 "f24907036f6af9211c1b33f3e7451bbc9fc5d322222969498db13fc42f96c4a0"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.3.0/aswap_0.3.0_darwin_amd64.tar.gz"
      sha256 "db07ca95247cb4d9b7bd80280283f155ee4684efb7b28c79dff6de5d63ce4be2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.3.0/aswap_0.3.0_linux_arm64.tar.gz"
      sha256 "6571514dd1886fb29b49c812355bf56c8b782da0d0dc674126188e763573f278"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.3.0/aswap_0.3.0_linux_amd64.tar.gz"
      sha256 "f114029779834683837b2b253e60c5b95de70d885f4c06e47e70ca31610c3b4d"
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
