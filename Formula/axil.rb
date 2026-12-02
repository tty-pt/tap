class Axil < Formula
  desc "axil binary package"
  homepage "https://github.com/tty-pt/axil"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/axil/releases/download/v1.10.0/axil-1.10.0-brew-arm64.tar.gz"
    sha256 "738cf0d1818caa35c939eaf2eba14ba56b1c413f17368d4611f1983ab7216a0c"
  else
    url "https://github.com/tty-pt/axil/releases/download/v1.10.0/axil-1.10.0-brew-x86_64.tar.gz"
    sha256 "6f833cf2e4f2023bc6baecbbe53cb4c19a613cd6192838488cb1836e4ad84dde"
  end
  version "1.10.0"
  depends_on "libstele"
  depends_on "libcorm"
  depends_on "libxylem"
  depends_on "openssl"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
