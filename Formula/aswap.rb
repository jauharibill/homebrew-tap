class Aswap < Formula
  desc "Move a coding-agent session to your next account when one hits its usage limit"
  homepage "https://github.com/jauharibill/aswap"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.20.2/aswap_0.20.2_darwin_arm64.tar.gz"
      sha256 "9def40b2566ec0aa1c38fdc80826165da9135804fa04e1a33e758ca483e080d7"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.20.2/aswap_0.20.2_darwin_amd64.tar.gz"
      sha256 "e3ecdd9693bb9495e784ef8f4b5ee8a82d4323fe46e68ba5df8d6310db9215fe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.20.2/aswap_0.20.2_linux_arm64.tar.gz"
      sha256 "2b054968a4173f0d7e49d197a149498da73a90aace29146124f5a3cbdd731156"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.20.2/aswap_0.20.2_linux_amd64.tar.gz"
      sha256 "af9c43c5dc21b65a7d5e19dde8f39b6bc06af453aad273be2f7d2d8ae7d9d3eb"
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
