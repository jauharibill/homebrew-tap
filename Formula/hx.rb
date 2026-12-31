class Hx < Formula
  desc "Lightweight coding agent with chat channels, in one Rust binary"
  homepage "https://helix.bill.web.id"
  url "https://github.com/jauharibill/hx/releases/download/v0.24.0/hx_0.24.0_linux_amd64.tar.gz"
  sha256 "3077ef939ac6c0b0e4863af9b029e551d06968db9f52db4572da0cb4bb15adf1"
  license "MIT"

  depends_on arch: :x86_64
  depends_on :linux

  def install
    bin.install "hx"
  end

  test do
    assert_match "hx 0.24.0", shell_output("#{bin}/hx --version")
  end
end
