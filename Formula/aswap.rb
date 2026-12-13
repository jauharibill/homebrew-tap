class Aswap < Formula
  desc "Move a coding-agent session to your next account when one hits its usage limit"
  homepage "https://github.com/jauharibill/aswap"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.11.0/aswap_0.11.0_darwin_arm64.tar.gz"
      sha256 "fb77724ff4867e6b163748b3ffa4e5fd61e00e4cf30d29f74222005b810d7056"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.11.0/aswap_0.11.0_darwin_amd64.tar.gz"
      sha256 "77798423785dea3a3118a631ea59e7b6176aab53caf24e7cddaf5f296d3c2cae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.11.0/aswap_0.11.0_linux_arm64.tar.gz"
      sha256 "919297629da2c91528b2b26a86521168de6e80333d3685ce9a122ead20d2bc59"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.11.0/aswap_0.11.0_linux_amd64.tar.gz"
      sha256 "7d5b36a07f9cd1022f6a9df3f55e0fd4b1d4ccbc17d7552a45ab61304882c950"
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
