class Hx < Formula
  desc "Lightweight coding agent with chat channels, in one Rust binary"
  homepage "https://helix.bill.web.id"
  url "https://github.com/jauharibill/hx/releases/download/v0.26.1/hx_0.26.1_linux_amd64.tar.gz"
  sha256 "3e216fb4bec022902f2da3bb4ced671aff8b8e5466a61421175a8e06631b6fe0"
  license "MIT"

  depends_on arch: :x86_64
  depends_on :linux

  def install
    bin.install "hx"
  end

  test do
    assert_match "hx 0.26.1", shell_output("#{bin}/hx --version")
  end
end
