class Hx < Formula
  desc "Lean multi-model agent harness with CLI and chat channels"
  homepage "https://github.com/jauharibill/hx"
  url "https://github.com/jauharibill/hx/releases/download/v0.4.0/hx_0.4.0_linux_amd64.tar.gz"
  sha256 "bba8fec87b7ffd394f8d3497cab2218052500cfab39665957744f4bd06571ee7"
  license "MIT"

  depends_on :linux
  depends_on arch: :x86_64

  def install
    bin.install "hx"
  end

  test do
    assert_match "hx 0.4.0", shell_output("#{bin}/hx --version")
  end
end
