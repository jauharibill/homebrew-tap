class Aswap < Formula
  desc "Move a coding-agent session to your next account when one hits its usage limit"
  homepage "https://github.com/jauharibill/aswap"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.16.0/aswap_0.16.0_darwin_arm64.tar.gz"
      sha256 "08ffe5681ef81f2bd5b69e9ae7daf23b5e2400b4b80b12993de593e5d0a06d78"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.16.0/aswap_0.16.0_darwin_amd64.tar.gz"
      sha256 "95cd68c6d04aad4762d02e97b07cc75fc6939f8da42949a740b2e0436bcf4883"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.16.0/aswap_0.16.0_linux_arm64.tar.gz"
      sha256 "29647f02c5b32ba2489f387a78f29737f7ffa81b4a641276a569cec71d3c139c"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.16.0/aswap_0.16.0_linux_amd64.tar.gz"
      sha256 "bd45d0c6630dcdb9965b537a06376f2c3bff229171bbe6dbdde53315990bed87"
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
