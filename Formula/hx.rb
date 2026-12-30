class Hx < Formula
  desc "Hermes alternative built in Rust: agent CLI with chat channels"
  homepage "https://helix.bill.web.id"
  url "https://github.com/jauharibill/hx/releases/download/v0.18.0/hx_0.18.0_linux_amd64.tar.gz"
  sha256 "5f796e4fc42f01b05eac7d3d829aa44a081ccd19a9b127672bb1f9b0369eaf0d"
  license "MIT"

  depends_on arch: :x86_64
  depends_on :linux

  def install
    bin.install "hx"
  end

  test do
    assert_match "hx 0.18.0", shell_output("#{bin}/hx --version")
  end
end
