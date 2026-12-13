class Aswap < Formula
  desc "Move a coding-agent session to your next account when one hits its usage limit"
  homepage "https://github.com/jauharibill/aswap"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.8.0/aswap_0.8.0_darwin_arm64.tar.gz"
      sha256 "37b13fee5ab0d94c716c9fd9018ea44068980b9705a925cab2dc219cea435b2c"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.8.0/aswap_0.8.0_darwin_amd64.tar.gz"
      sha256 "fa77b4f8c3dc74351dbca0d9cdfdaee6939d9976f8ee99143d007a9bb62c9009"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.8.0/aswap_0.8.0_linux_arm64.tar.gz"
      sha256 "61ac044ba8b483438dcd4047ecce78cc1227c5e9d9ba1c346f3a30e9f7ad6731"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.8.0/aswap_0.8.0_linux_amd64.tar.gz"
      sha256 "927a2232d2c5df0cf6ea799b67c4b6d19e229208689a36a3236bb429d812c623"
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
