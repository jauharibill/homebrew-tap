class Aswap < Formula
  desc "Move a coding-agent session to your next account when one hits its usage limit"
  homepage "https://github.com/jauharibill/aswap"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.5.0/aswap_0.5.0_darwin_arm64.tar.gz"
      sha256 "c4a6a2e0555f9272ae62b56a6d208cf802ac131fde31c3200edc75981f7c45d0"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.5.0/aswap_0.5.0_darwin_amd64.tar.gz"
      sha256 "e0101525144f2ef16aa8a496b7d6d822f1bbd9dc646836c128dfd58033fce9ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.5.0/aswap_0.5.0_linux_arm64.tar.gz"
      sha256 "1816c805f9102bb66f869f9799f9b3ca256336ae2cf3c4ed11296b96d7ef8893"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.5.0/aswap_0.5.0_linux_amd64.tar.gz"
      sha256 "e3f3768344b5d90ce8c3b9ac2acdb8262a17e148f850867a0ad2d49ba15a0fb1"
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
