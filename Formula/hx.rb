class Hx < Formula
  desc "Hermes alternative built in Rust: agent CLI with chat channels"
  homepage "https://helix.bill.web.id"
  url "https://github.com/jauharibill/hx/releases/download/v0.12.8/hx_0.12.8_linux_amd64.tar.gz"
  sha256 "380ec8b0a2cd01525d5eeaf53eca23c565bf6f155d9c1619f8f8248dab849fd2"
  license "MIT"

  depends_on arch: :x86_64
  depends_on :linux

  def install
    bin.install "hx"
  end

  test do
    assert_match "hx 0.12.8", shell_output("#{bin}/hx --version")
  end
end
