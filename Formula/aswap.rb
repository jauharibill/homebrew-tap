class Aswap < Formula
  desc "Move a coding-agent session to your next account when one hits its usage limit"
  homepage "https://github.com/jauharibill/aswap"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.20.3/aswap_0.20.3_darwin_arm64.tar.gz"
      sha256 "ed7d916a895808bd29af17726da312eb2ded964182853eb821460477c882aa5b"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.20.3/aswap_0.20.3_darwin_amd64.tar.gz"
      sha256 "486f0a40d5a62a5611ea915b516879f6dbc9b693c9a411293da9a9bffa798442"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.20.3/aswap_0.20.3_linux_arm64.tar.gz"
      sha256 "ae9a7aed2ab19fdda8c4bec9e98b1e841eee53dcb6348728059d770a3505d768"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.20.3/aswap_0.20.3_linux_amd64.tar.gz"
      sha256 "80d52ac3d26ce7ac3439b9ff9d31bab2bbd50c9114da80bd74b90d7662d457f9"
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
