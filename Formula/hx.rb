class Hx < Formula
  desc "Lightweight coding agent with chat channels, in one Rust binary"
  homepage "https://helix.bill.web.id"
  url "https://github.com/jauharibill/hx/releases/download/v0.18.1/hx_0.18.1_linux_amd64.tar.gz"
  sha256 "d8a999ae185550c97d3d004cd5aee65c71ed3b3511f4e13cbed35d07be2aabb0"
  license "MIT"

  depends_on arch: :x86_64
  depends_on :linux

  def install
    bin.install "hx"
  end

  test do
    assert_match "hx 0.18.1", shell_output("#{bin}/hx --version")
  end
end
