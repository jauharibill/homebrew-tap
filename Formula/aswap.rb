class Aswap < Formula
  desc "Move a coding-agent session to your next account when one hits its usage limit"
  homepage "https://github.com/jauharibill/aswap"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.5.1/aswap_0.5.1_darwin_arm64.tar.gz"
      sha256 "1b7e6e43bc3a269b6fb0d3c70aa3ca319aad59fbad7cf76341971f6064093d81"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.5.1/aswap_0.5.1_darwin_amd64.tar.gz"
      sha256 "af9d26db247ba9a2ba804470b2186371372ba37cba700d7dd4425cc54b13a105"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.5.1/aswap_0.5.1_linux_arm64.tar.gz"
      sha256 "53ec9af6038a2306522fe79b5e862d8441b435c7241e0a4b2229681736910012"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.5.1/aswap_0.5.1_linux_amd64.tar.gz"
      sha256 "c548f40457b31c6b973fc9b05430d3d69108d59c66c7c1629ad0fb2b5b4f03a0"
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
