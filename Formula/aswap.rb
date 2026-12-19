class Aswap < Formula
  desc "Move a coding-agent session to your next account when one hits its usage limit"
  homepage "https://github.com/jauharibill/aswap"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.15.0/aswap_0.15.0_darwin_arm64.tar.gz"
      sha256 "32f75002d4feaac0525821f20509e74a6ecc4ae908f9afff116ce25d7abc08af"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.15.0/aswap_0.15.0_darwin_amd64.tar.gz"
      sha256 "149aa94f49c07712a7d9a4e1e408fd59374230eb4c4eb5385354d867570be9a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.15.0/aswap_0.15.0_linux_arm64.tar.gz"
      sha256 "6402128c4bfcb7745e538130fb6b65e83dcef3faac059584eb7add5a7362d88f"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.15.0/aswap_0.15.0_linux_amd64.tar.gz"
      sha256 "5e53a3b992d135c2c8e0364cb5b8d1931ebc150f53ceb32d4638739852ee233c"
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
