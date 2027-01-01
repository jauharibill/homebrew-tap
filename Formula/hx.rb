class Hx < Formula
  desc "Lightweight coding agent with chat channels, in one Rust binary"
  homepage "https://helix.bill.web.id"
  url "https://github.com/jauharibill/hx/releases/download/v0.28.0/hx_0.28.0_linux_amd64.tar.gz"
  sha256 "dc0e2d6d972f91cfb15e0e1688b937b53afb86f7cb23425ca672a2cca67f7f2e"
  license "MIT"

  depends_on arch: :x86_64
  depends_on :linux

  def install
    bin.install "hx"
  end

  test do
    assert_match "hx 0.28.0", shell_output("#{bin}/hx --version")
  end
end
