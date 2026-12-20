class Aswap < Formula
  desc "Move a coding-agent session to your next account when one hits its usage limit"
  homepage "https://github.com/jauharibill/aswap"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.17.0/aswap_0.17.0_darwin_arm64.tar.gz"
      sha256 "ae4f7eb8feb6969b5374c60df4305ff0d766eb48cc5743959ac269c44cb922a3"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.17.0/aswap_0.17.0_darwin_amd64.tar.gz"
      sha256 "0509023619793e0792e1704ab1bbef907fb8c9f1df124beffbfb4ac8da8b28eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.17.0/aswap_0.17.0_linux_arm64.tar.gz"
      sha256 "c16645685212dbeb5ae8fb44219e6b7ebf48caf042aba9137e916ac8b1555fb1"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.17.0/aswap_0.17.0_linux_amd64.tar.gz"
      sha256 "21c624238519d8b638e65ebc473e3d1e4a7fb6f0ff478b79a411fac0e0259871"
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
