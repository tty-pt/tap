class Axil < Formula
  desc "axil binary package"
  homepage "https://github.com/tty-pt/axil"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/axil/releases/download/v1.11.0/axil-1.11.0-brew-arm64.tar.gz"
    sha256 "888d808d4a4b27538f07ab2319c66f67c50340f111731a0dbf04dc61812105d4"
  else
    url "https://github.com/tty-pt/axil/releases/download/v1.11.0/axil-1.11.0-brew-x86_64.tar.gz"
    sha256 "50c4f531338d6da1403646b081a4a59098b7965b66549a6458ec3ca68d3e79b8"
  end
  version "1.11.0"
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
