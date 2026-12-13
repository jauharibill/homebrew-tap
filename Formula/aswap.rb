class Aswap < Formula
  desc "Move a coding-agent session to your next account when one hits its usage limit"
  homepage "https://github.com/jauharibill/aswap"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.9.0/aswap_0.9.0_darwin_arm64.tar.gz"
      sha256 "3d722b420a63e51cdff044cb8e20581be57e4ec78eceb1e43c29f89489d8e122"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.9.0/aswap_0.9.0_darwin_amd64.tar.gz"
      sha256 "4b964e6e039ab3f6402860450497659bd345551694ed54bb5af724168f09f807"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.9.0/aswap_0.9.0_linux_arm64.tar.gz"
      sha256 "fc5d70982f3c60ebac1b46cf7437688c4735ba4b331aa243050073138378c139"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.9.0/aswap_0.9.0_linux_amd64.tar.gz"
      sha256 "c4a170b3d735b568f678090c8d1c291c75770c658222caa6cdaef0dee925bcd5"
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
