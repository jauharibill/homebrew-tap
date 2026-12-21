class Hx < Formula
  desc "Lean multi-model agent harness with CLI and chat channels"
  homepage "https://github.com/jauharibill/hx"
  url "https://github.com/jauharibill/hx/releases/download/v0.3.0/hx_0.3.0_linux_amd64.tar.gz"
  sha256 "99eaa0305d56b966e809f2a3f12647589b58bf761cc0a6fba57126e58d7ff9"
  license "MIT"

  depends_on :linux
  depends_on arch: :x86_64

  def install
    bin.install "hx"
  end

  test do
    assert_match "hx 0.3.0", shell_output("#{bin}/hx --version")
  end
end
