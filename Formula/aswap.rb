class Aswap < Formula
  desc "Move a coding-agent session to your next account when one hits its usage limit"
  homepage "https://github.com/jauharibill/aswap"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.18.0/aswap_0.18.0_darwin_arm64.tar.gz"
      sha256 "1f159d8bedcca95f5c02c8f973ec3ad5a44afeff2c322cb769c4d076c25877cc"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.18.0/aswap_0.18.0_darwin_amd64.tar.gz"
      sha256 "05ac48e6c1ee4e947d99877f4e365c5f639356a47a0b2c54d6b80ced0af47bcb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.18.0/aswap_0.18.0_linux_arm64.tar.gz"
      sha256 "5854799f24c265d1efd83c65bbd4c064f41cb29892670df3aa7ee47822ae5fc7"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.18.0/aswap_0.18.0_linux_amd64.tar.gz"
      sha256 "382d0a9805738596b1a754cdc1ba553e829728c00d45c4b3b8ecb08590a15f8d"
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
