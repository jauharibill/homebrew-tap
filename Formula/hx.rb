class Hx < Formula
  desc "Hermes alternative built in Rust: agent CLI with chat channels"
  homepage "https://helix.bill.web.id"
  url "https://github.com/jauharibill/hx/releases/download/v0.12.1/hx_0.12.1_linux_amd64.tar.gz"
  sha256 "ed5134419a992d76f95fa37304c6cd39efef4276648f92a79431c428f0e7d0d9"
  license "MIT"

  depends_on arch: :x86_64
  depends_on :linux

  def install
    bin.install "hx"
  end

  test do
    assert_match "hx 0.12.1", shell_output("#{bin}/hx --version")
  end
end
