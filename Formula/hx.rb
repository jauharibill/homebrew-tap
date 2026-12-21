class Hx < Formula
  desc "Lean multi-model agent harness with CLI and chat channels"
  homepage "https://github.com/jauharibill/hx"
  url "https://github.com/jauharibill/hx/releases/download/v0.3.0/hx_0.3.0_linux_amd64.tar.gz"
  sha256 "6a9b44be00383d80594755ba5174e8971d18150736a334b947e39e62b5970559"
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
