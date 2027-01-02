class Hx < Formula
  desc "Lightweight coding agent with chat channels, in one Rust binary"
  homepage "https://helix.bill.web.id"
  url "https://github.com/jauharibill/hx/releases/download/v0.30.1/hx_0.30.1_linux_amd64.tar.gz"
  sha256 "41ea9d225a81322a9ff900cc98b53a8d6e06ce9609ac5aabc7b16a8974aaec63"
  license "MIT"

  depends_on arch: :x86_64
  depends_on :linux

  def install
    bin.install "hx"
  end

  test do
    assert_match "hx 0.30.1", shell_output("#{bin}/hx --version")
  end
end
