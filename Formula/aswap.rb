class Aswap < Formula
  desc "Move a coding-agent session to your next account when one hits its usage limit"
  homepage "https://github.com/jauharibill/aswap"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.6.0/aswap_0.6.0_darwin_arm64.tar.gz"
      sha256 "6a534cfa1f75db1e5184c5f87ffc71a80591434c6bbd62190ba5ff660e49cced"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.6.0/aswap_0.6.0_darwin_amd64.tar.gz"
      sha256 "a077e5691a9c1970d624609fc53bdcd1d1b9ff206a9f94d90198f7be7931f3f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.6.0/aswap_0.6.0_linux_arm64.tar.gz"
      sha256 "94aa9cc50d86d7e5a40eaeef0002f53f011c21c0c518bb52421e2314fe3b3a9f"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.6.0/aswap_0.6.0_linux_amd64.tar.gz"
      sha256 "9236308f4d3fa61a196a945f89126be4b9bc435e25cf43c1d5ee1439f1c4a7d9"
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
