class Hx < Formula
  desc "Lightweight coding agent with chat channels, in one Rust binary"
  homepage "https://helix.bill.web.id"
  url "https://github.com/jauharibill/hx/releases/download/v0.31.0/hx_0.31.0_linux_amd64.tar.gz"
  sha256 "bfe1e54799f4ac4fb9f7eeec9385a9cd7fdb8ba65950c37199bd8b48d28c29ea"
  license "MIT"

  depends_on arch: :x86_64
  depends_on :linux

  def install
    bin.install "hx"
  end

  test do
    assert_match "hx 0.31.0", shell_output("#{bin}/hx --version")
  end
end
