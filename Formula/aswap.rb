class Aswap < Formula
  desc "Move a coding-agent session to your next account when one hits its usage limit"
  homepage "https://github.com/jauharibill/aswap"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.10.0/aswap_0.10.0_darwin_arm64.tar.gz"
      sha256 "80636bf84d00bbce1d5e291c902fae4d365d023ee3f532781ae452d84be301e1"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.10.0/aswap_0.10.0_darwin_amd64.tar.gz"
      sha256 "25b348f69cd8fbfa88d6493fe5999969efc58367ae220bcb6d4d094d00f0484d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.10.0/aswap_0.10.0_linux_arm64.tar.gz"
      sha256 "7facb5cfd3f7c8737385b8be9b1a3fe4193d53138e64f3046841be4c07975567"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.10.0/aswap_0.10.0_linux_amd64.tar.gz"
      sha256 "a9ef7f6721e02c756c48bdb48054afd66155947612584a9c778627621b7db12e"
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
