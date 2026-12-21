class Hx < Formula
  desc "Hermes alternative built in Rust: agent CLI with chat channels"
  homepage "https://helix.bill.web.id"
  url "https://github.com/jauharibill/hx/releases/download/v0.5.0/hx_0.5.0_linux_amd64.tar.gz"
  sha256 "463aa7a086ad0fe6ba14b0708a87f4863302c99849f412db572dd2bdc525aeba"
  license "MIT"

  depends_on arch: :x86_64
  depends_on :linux

  def install
    bin.install "hx"
  end

  test do
    assert_match "hx 0.5.0", shell_output("#{bin}/hx --version")
  end
end
