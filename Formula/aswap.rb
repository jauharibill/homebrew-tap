class Aswap < Formula
  desc "Move a coding-agent session to your next account when one hits its usage limit"
  homepage "https://github.com/jauharibill/aswap"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.12.0/aswap_0.12.0_darwin_arm64.tar.gz"
      sha256 "b97352d3aa152ca2fbed9921817430a1cdada6ea64241fee08aee0e0cf2565fe"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.12.0/aswap_0.12.0_darwin_amd64.tar.gz"
      sha256 "c09c9b84b9e67bf0915e9104bc05d5a919185b4b0385008cd40cae2e8b3a6b3d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.12.0/aswap_0.12.0_linux_arm64.tar.gz"
      sha256 "b86db14ed76789d8ea0852cb8377c3ff65fb91b3726d88ad5c38a5f1bf332df0"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.12.0/aswap_0.12.0_linux_amd64.tar.gz"
      sha256 "37b8d72cb22b72660b754b0d41d613f2164d299dd58221a9124e8710fd94d5c9"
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
