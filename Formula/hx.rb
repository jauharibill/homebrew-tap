class Hx < Formula
  desc "Lightweight coding agent with chat channels, in one Rust binary"
  homepage "https://helix.bill.web.id"
  url "https://github.com/jauharibill/hx/releases/download/v0.27.0/hx_0.27.0_linux_amd64.tar.gz"
  sha256 "72d2678218b6e1aa8a94eb1293312afa1379fc8d30548b0089e8cb41a5972cb2"
  license "MIT"

  depends_on arch: :x86_64
  depends_on :linux

  def install
    bin.install "hx"
  end

  test do
    assert_match "hx 0.27.0", shell_output("#{bin}/hx --version")
  end
end
