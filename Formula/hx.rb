class Hx < Formula
  desc "Hermes alternative built in Rust: agent CLI with chat channels"
  homepage "https://helix.bill.web.id"
  url "https://github.com/jauharibill/hx/releases/download/v0.11.1/hx_0.11.1_linux_amd64.tar.gz"
  sha256 "b4f9299ac885bca3925cf28dfaeb5a229c0bd4587eb99349c3c5cd0fb5754d64"
  license "MIT"

  depends_on arch: :x86_64
  depends_on :linux

  def install
    bin.install "hx"
  end

  test do
    assert_match "hx 0.11.1", shell_output("#{bin}/hx --version")
  end
end
