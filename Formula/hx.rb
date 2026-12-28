class Hx < Formula
  desc "Hermes alternative built in Rust: agent CLI with chat channels"
  homepage "https://helix.bill.web.id"
  url "https://github.com/jauharibill/hx/releases/download/v0.12.3/hx_0.12.3_linux_amd64.tar.gz"
  sha256 "b5e840f9b3dbf64e4cf6698fa3bf77129e81a9e2dfd0884d275d749687958bf2"
  license "MIT"

  depends_on arch: :x86_64
  depends_on :linux

  def install
    bin.install "hx"
  end

  test do
    assert_match "hx 0.12.3", shell_output("#{bin}/hx --version")
  end
end
