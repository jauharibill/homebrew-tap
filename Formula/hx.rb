class Hx < Formula
  desc "Hermes alternative built in Rust: agent CLI with chat channels"
  homepage "https://helix.bill.web.id"
  url "https://github.com/jauharibill/hx/releases/download/v0.12.4/hx_0.12.4_linux_amd64.tar.gz"
  sha256 "00cdc8f67e51f464a0e2e2e79512b6fa13dbf306cb841e6b8e7fc20a070b8d88"
  license "MIT"

  depends_on arch: :x86_64
  depends_on :linux

  def install
    bin.install "hx"
  end

  test do
    assert_match "hx 0.12.4", shell_output("#{bin}/hx --version")
  end
end
