class Hx < Formula
  desc "Lean multi-model agent harness with CLI and chat channels"
  homepage "https://github.com/jauharibill/hx"
  url "https://github.com/jauharibill/hx/releases/download/v0.3.0/hx_0.3.0_linux_amd64.tar.gz"
  sha256 "0b17762c9b7d933afbc2ade1cf7ea218d58f6a6584935c3e12bc8d6f0cf97f4f"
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
