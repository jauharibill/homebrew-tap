class Hx < Formula
  desc "Lean multi-model agent harness with CLI and chat channels"
  homepage "https://github.com/jauharibill/hx"
  url "https://github.com/jauharibill/hx/releases/download/v0.5.0/hx_0.5.0_linux_amd64.tar.gz"
  sha256 "463aa7a086ad0fe6ba14b0708a87f4863302c99849f412db572dd2bdc525aeba"
  license "MIT"

  depends_on :linux
  depends_on arch: :x86_64

  def install
    bin.install "hx"
  end

  test do
    assert_match "hx 0.5.0", shell_output("#{bin}/hx --version")
  end
end
