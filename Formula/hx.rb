class Hx < Formula
  desc "Hermes alternative built in Rust: agent CLI with chat channels"
  homepage "https://helix.bill.web.id"
  url "https://github.com/jauharibill/hx/releases/download/v0.12.6/hx_0.12.6_linux_amd64.tar.gz"
  sha256 "77c83c054879b631d2471dec925b21c8dd7b06c1e6aef83e728ad40059394226"
  license "MIT"

  depends_on arch: :x86_64
  depends_on :linux

  def install
    bin.install "hx"
  end

  test do
    assert_match "hx 0.12.6", shell_output("#{bin}/hx --version")
  end
end
