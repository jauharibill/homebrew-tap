class Hx < Formula
  desc "Lightweight coding agent with chat channels, in one Rust binary"
  homepage "https://helix.bill.web.id"
  url "https://github.com/jauharibill/hx/releases/download/v0.27.1/hx_0.27.1_linux_amd64.tar.gz"
  sha256 "1dbce54e8984c97f8ca8ac1efcd36c4eecd5f70dd690c713353f3dfe9c23c07d"
  license "MIT"

  depends_on arch: :x86_64
  depends_on :linux

  def install
    bin.install "hx"
  end

  test do
    assert_match "hx 0.27.1", shell_output("#{bin}/hx --version")
  end
end
