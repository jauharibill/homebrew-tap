class Hx < Formula
  desc "Hermes alternative built in Rust: agent CLI with chat channels"
  homepage "https://helix.bill.web.id"
  url "https://github.com/jauharibill/hx/releases/download/v0.5.1/hx_0.5.1_linux_amd64.tar.gz"
  sha256 "2ba5d2f1f3e3902c0bb6e6c35bbc55e219124d9f2c65e414400db794efd6d79a"
  license "MIT"

  depends_on arch: :x86_64
  depends_on :linux

  def install
    bin.install "hx"
  end

  test do
    assert_match "hx 0.5.1", shell_output("#{bin}/hx --version")
  end
end
