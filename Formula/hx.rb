class Hx < Formula
  desc "Lightweight coding agent with chat channels, in one Rust binary"
  homepage "https://helix.bill.web.id"
  url "https://github.com/jauharibill/hx/releases/download/v0.22.0/hx_0.22.0_linux_amd64.tar.gz"
  sha256 "c8d3b7c34baea0c6dd0a87e67adc6deb5fd6ac50e02aea493aa5ea8fc581248e"
  license "MIT"

  depends_on arch: :x86_64
  depends_on :linux

  def install
    bin.install "hx"
  end

  test do
    assert_match "hx 0.22.0", shell_output("#{bin}/hx --version")
  end
end
