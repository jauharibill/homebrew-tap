class Hx < Formula
  desc "Lightweight coding agent with chat channels, in one Rust binary"
  homepage "https://helix.bill.web.id"
  url "https://github.com/jauharibill/hx/releases/download/v0.26.0/hx_0.26.0_linux_amd64.tar.gz"
  sha256 "e75d9cd76c353c5d004d4be9e051ee7593f1fcb0e637de0f8a0d6c94374b40ac"
  license "MIT"

  depends_on arch: :x86_64
  depends_on :linux

  def install
    bin.install "hx"
  end

  test do
    assert_match "hx 0.26.0", shell_output("#{bin}/hx --version")
  end
end
