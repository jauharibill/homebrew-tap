class Aswap < Formula
  desc "Move a coding-agent session to your next account when one hits its usage limit"
  homepage "https://github.com/jauharibill/aswap"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.9.1/aswap_0.9.1_darwin_arm64.tar.gz"
      sha256 "79ccc29143c38292a5d846a08db6ff3abd941f601ee58eb8da1b9e9b9dbe379b"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.9.1/aswap_0.9.1_darwin_amd64.tar.gz"
      sha256 "c54e1588a79552aa05a275ca96af69bcfc4a93ab3c15c78ce30f940021903a15"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.9.1/aswap_0.9.1_linux_arm64.tar.gz"
      sha256 "dcbe315fb05c6e14683e04239e5b44d8e27fc2e70ea628d432f6f30486e7d455"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.9.1/aswap_0.9.1_linux_amd64.tar.gz"
      sha256 "c39bb6cd1d210fa808ac9b5f276efd1d1f55eb3efc98f3c004ad40e7bc0f945c"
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
