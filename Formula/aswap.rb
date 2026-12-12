class Aswap < Formula
  desc "Move a coding-agent session to your next account when one hits its usage limit"
  homepage "https://github.com/jauharibill/aswap"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.3.1/aswap_0.3.1_darwin_arm64.tar.gz"
      sha256 "d62d8d6add4ed69fd8a4edb56dea710cdd54e543271cf9624b4bff43244b00cd"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.3.1/aswap_0.3.1_darwin_amd64.tar.gz"
      sha256 "3ec7914b618ee36f29b46f349c0eb5b172f204c8af92d24c1da32bacfb25225c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.3.1/aswap_0.3.1_linux_arm64.tar.gz"
      sha256 "e52c43a01a43870761bcdcdb90aafa229394e3fb4718c53d3a5667534753383c"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.3.1/aswap_0.3.1_linux_amd64.tar.gz"
      sha256 "27683a0a804b6a47f53519b76f5e1e785f7e69b3840b11172811cd185bef5675"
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
