class Aswap < Formula
  desc "Move a coding-agent session to your next account when one hits its usage limit"
  homepage "https://github.com/jauharibill/aswap"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.14.0/aswap_0.14.0_darwin_arm64.tar.gz"
      sha256 "6811fe6ef5b19607019a1bfe5a426f3a2e6ce1ec8a4ad85668242e8191d85ece"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.14.0/aswap_0.14.0_darwin_amd64.tar.gz"
      sha256 "9290392419d366f398e516b80b8d9eb3785b369dc1a4d95a2dff180e6dfecce9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jauharibill/aswap/releases/download/v0.14.0/aswap_0.14.0_linux_arm64.tar.gz"
      sha256 "bbe90b056de2e2312c91d827a9c351eeb7433715c94203e5d4eb052e1d340d5d"
    end
    on_intel do
      url "https://github.com/jauharibill/aswap/releases/download/v0.14.0/aswap_0.14.0_linux_amd64.tar.gz"
      sha256 "96ead814728d7222c15fc85c6c837a36ff5330a2b7b6d306b55ccb3edbcef50d"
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
