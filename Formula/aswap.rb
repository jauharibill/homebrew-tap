class Aswap < Formula
  desc "Move a coding-agent session to your next account when one hits its usage limit"
  homepage "https://github.com/jauharibill/aswap"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.7.1/aswap_0.7.1_darwin_arm64.tar.gz"
      sha256 "3a0e19ae4ae16fa878ca72a9753e20f639b517cd24dab02c85514f0a1a8cef7b"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.7.1/aswap_0.7.1_darwin_amd64.tar.gz"
      sha256 "2ec0cc4fa08c5ce98b1cbfb04a0ed353fa0eed8126516066109d1fdf48df27ab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.7.1/aswap_0.7.1_linux_arm64.tar.gz"
      sha256 "ad7ce44684abb5a3ffa1f854f5f8d9c4fcceae99214a47b057917924ce432cfd"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.7.1/aswap_0.7.1_linux_amd64.tar.gz"
      sha256 "dfb120faf4aef4dd45155bb7477a554292af79890634f5afbb4dc44ebcd85784"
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
