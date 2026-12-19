class Aswap < Formula
  desc "Move a coding-agent session to your next account when one hits its usage limit"
  homepage "https://github.com/jauharibill/aswap"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.13.0/aswap_0.13.0_darwin_arm64.tar.gz"
      sha256 "c892eef4134a168a116b60279176356cb1405072a1456dd8bc7271dabfed0c58"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.13.0/aswap_0.13.0_darwin_amd64.tar.gz"
      sha256 "68bfdad9c46c7f62c82e8940cc1f56f5caa94cb58c0ed6dbc76918ced9b08332"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.13.0/aswap_0.13.0_linux_arm64.tar.gz"
      sha256 "bb21ee8ddf3f7346e1f977fc9580e7087faba811c71193ab99c2b41fb4443e88"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.13.0/aswap_0.13.0_linux_amd64.tar.gz"
      sha256 "c67f57c1fae7ed262ad5e4b4fcda33a57dfe5b653c2cd1e3db04071964e550ca"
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
