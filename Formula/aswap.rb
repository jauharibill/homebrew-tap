class Aswap < Formula
  desc "Move a coding-agent session to your next account when one hits its usage limit"
  homepage "https://github.com/jauharibill/aswap"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.19.0/aswap_0.19.0_darwin_arm64.tar.gz"
      sha256 "898df0932323e8d884e0397749f5434cb3be38bd845f357e5c01fa9925462a62"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.19.0/aswap_0.19.0_darwin_amd64.tar.gz"
      sha256 "75965e3f47970fb3945a56630e7a5fcbd4d9b3c2ee766f4557b798867f997c86"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.19.0/aswap_0.19.0_linux_arm64.tar.gz"
      sha256 "2046f3ebbfdde4a8708f51677c2d724b45e23d1b901622003574c7fa58e1008d"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.19.0/aswap_0.19.0_linux_amd64.tar.gz"
      sha256 "511bb004848f9f2d108f41bb82f2de85960aaf5b95bfac3b5c49c6d37676cf10"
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
