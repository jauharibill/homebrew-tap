class Aswap < Formula
  desc "Move a coding-agent session to your next account when one hits its usage limit"
  homepage "https://github.com/jauharibill/aswap"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.6.1/aswap_0.6.1_darwin_arm64.tar.gz"
      sha256 "97b3bf07c95db11df90fbf71a6a2586ead8bd6d3a8e7f807066fd0a7fe7c8cd9"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.6.1/aswap_0.6.1_darwin_amd64.tar.gz"
      sha256 "3dc94550c7ee2a1a346af7c4db3f11d874d7408f965be27c9828ad297b765660"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.6.1/aswap_0.6.1_linux_arm64.tar.gz"
      sha256 "6084a62afc8c5a8298161a48ba67dff0be0ccd9f1a5f8bcec4e4b50bad4d79bc"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.6.1/aswap_0.6.1_linux_amd64.tar.gz"
      sha256 "047a58ba7a2378e0982cbef666f9ecf14b471c1e3c3a28e18b02273a660c7441"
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
