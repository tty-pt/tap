class NdRegion < Formula
  desc "nd-region binary package"
  homepage "https://github.com/tty-pt/nd-region"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-region/releases/download/v0.1.1/nd-region-0.1.1-brew-arm64.tar.gz"
    sha256 "1de3c81c544a40abd4a185abe6e25be53fec36066c1e277873531f58728e971d"
  else
    url "https://github.com/tty-pt/nd-region/releases/download/v0.1.1/nd-region-0.1.1-brew-x86_64.tar.gz"
    sha256 "a4764617f147d1fe3de856440247243c4191c606ac79c7d2f01072743e17321b"
  end
  version "0.1.1"
  depends_on "libstele"
  depends_on "libcorm"
  depends_on "libxylem"
  depends_on "axil-nd"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
