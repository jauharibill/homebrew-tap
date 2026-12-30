class Hx < Formula
  desc "Hermes alternative built in Rust: agent CLI with chat channels"
  homepage "https://helix.bill.web.id"
  url "https://github.com/jauharibill/hx/releases/download/v0.17.1/hx_0.17.1_linux_amd64.tar.gz"
  sha256 "ce4531df8296b32867cf3761ca3533290c3fce214127e504e4a27a607a77b0c7"
  license "MIT"

  depends_on arch: :x86_64
  depends_on :linux

  def install
    bin.install "hx"
  end

  test do
    assert_match "hx 0.17.1", shell_output("#{bin}/hx --version")
  end
end
