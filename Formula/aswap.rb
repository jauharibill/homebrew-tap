class Aswap < Formula
  desc "Move a coding-agent session to your next account when one hits its usage limit"
  homepage "https://github.com/jauharibill/aswap"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.7.0/aswap_0.7.0_darwin_arm64.tar.gz"
      sha256 "8f636fb65948dea6ce7d8aeea2994156ae1933c3b8fe8ba7c7572bc3b3a9c0e2"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.7.0/aswap_0.7.0_darwin_amd64.tar.gz"
      sha256 "0e5e045ed77fba35dc0c4fae8f649f57ae6c9430a7c243c236ab4923951e0f4d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.7.0/aswap_0.7.0_linux_arm64.tar.gz"
      sha256 "3831e2b4bb9226c3b301ff44c639381baeb4b0109ca6419879555c0d364d73f4"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.7.0/aswap_0.7.0_linux_amd64.tar.gz"
      sha256 "d6311128972173d475ed3614eab173304784d7b5810081a6f49f0a06e00a741f"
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
