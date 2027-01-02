class Hx < Formula
  desc "Lightweight coding agent with chat channels, in one Rust binary"
  homepage "https://helix.bill.web.id"
  url "https://github.com/jauharibill/hx/releases/download/v0.30.0/hx_0.30.0_linux_amd64.tar.gz"
  sha256 "9f327894c8c144c5e4d9634ccaacaa10690b389f06bef59743d533b1f3ea7f7a"
  license "MIT"

  depends_on arch: :x86_64
  depends_on :linux

  def install
    bin.install "hx"
  end

  test do
    assert_match "hx 0.30.0", shell_output("#{bin}/hx --version")
  end
end
