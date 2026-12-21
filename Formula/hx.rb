class Hx < Formula
  desc "Hermes alternative built in Rust: agent CLI with chat channels"
  homepage "https://helix.bill.web.id"
  url "https://github.com/jauharibill/hx/releases/download/v0.6.1/hx_0.6.1_linux_amd64.tar.gz"
  sha256 "a770cc0bfce1ac730a6829fae57bcdb4d4aa8bd5651106cccb600e8a0657fa01"
  license "MIT"

  depends_on arch: :x86_64
  depends_on :linux

  def install
    bin.install "hx"
  end

  test do
    assert_match "hx 0.6.1", shell_output("#{bin}/hx --version")
  end
end
