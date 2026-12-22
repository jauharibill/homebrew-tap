class Hx < Formula
  desc "Hermes alternative built in Rust: agent CLI with chat channels"
  homepage "https://helix.bill.web.id"
  url "https://github.com/jauharibill/hx/releases/download/v0.11.0/hx_0.11.0_linux_amd64.tar.gz"
  sha256 "14d1dd9bfee81ce2ec237e4217c8582231b6ce9ce7793772042f7b6dac41bc54"
  license "MIT"

  depends_on arch: :x86_64
  depends_on :linux

  def install
    bin.install "hx"
  end

  test do
    assert_match "hx 0.11.0", shell_output("#{bin}/hx --version")
  end
end
