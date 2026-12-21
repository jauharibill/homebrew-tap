class Hx < Formula
  desc "Hermes alternative built in Rust: agent CLI with chat channels"
  homepage "https://helix.bill.web.id"
  url "https://github.com/jauharibill/hx/releases/download/v0.6.0/hx_0.6.0_linux_amd64.tar.gz"
  sha256 "0dbbc5ce3b59e2aed224bda8f0bafd2f2dd397c1a9195e52eed6d4fa0c7e6d18"
  license "MIT"

  depends_on arch: :x86_64
  depends_on :linux

  def install
    bin.install "hx"
  end

  test do
    assert_match "hx 0.6.0", shell_output("#{bin}/hx --version")
  end
end
