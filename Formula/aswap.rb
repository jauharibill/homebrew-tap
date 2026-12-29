class Aswap < Formula
  desc "Move a coding-agent session to your next account when one hits its usage limit"
  homepage "https://github.com/jauharibill/aswap"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.20.1/aswap_0.20.1_darwin_arm64.tar.gz"
      sha256 "d57cd7d1bd69b218b579e1711098bbfd7b06048a489622001802ab83eba80ec5"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.20.1/aswap_0.20.1_darwin_amd64.tar.gz"
      sha256 "737573b0d47566f2373c67425ddd84d54d916590e4c522a42a8fb388141d8b0d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.20.1/aswap_0.20.1_linux_arm64.tar.gz"
      sha256 "4eb4f0565b2f26d854116545e82dd3c9704525024a71ee1b69909c98e80cd4df"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.20.1/aswap_0.20.1_linux_amd64.tar.gz"
      sha256 "faa857a13a0f5ee439dd1f1a79cbf0eb1f09265987d7f4390fb496f5c8695fb8"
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
