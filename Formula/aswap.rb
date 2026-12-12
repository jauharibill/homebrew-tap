class Aswap < Formula
  desc "Move a coding-agent session to your next account when one hits its usage limit"
  homepage "https://github.com/jauharibill/aswap"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.4.0/aswap_0.4.0_darwin_arm64.tar.gz"
      sha256 "e51c86434d5ef761f112bddd76a93802450fc43e6e074431c134f8ef634b3573"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.4.0/aswap_0.4.0_darwin_amd64.tar.gz"
      sha256 "1973ac5b68b0e92367daa834b009d9958e53f575ecf934fdfd01f4aae6efebfc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.4.0/aswap_0.4.0_linux_arm64.tar.gz"
      sha256 "3d52ea36d37bb4066f105a113af3b878b8663a17f53f99f60b88b0cc61641197"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.4.0/aswap_0.4.0_linux_amd64.tar.gz"
      sha256 "38495fc898587db9eb8e09c6d2beb954cd9fe1f4d724a1081f19d280ba0778c5"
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
