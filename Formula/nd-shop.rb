class NdShop < Formula
  desc "nd-shop binary package"
  homepage "https://github.com/tty-pt/nd-shop"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-shop/releases/download/v1.0.3/nd-shop-1.0.3-brew-arm64.tar.gz"
    sha256 "35d0d5a9b73748d8396bf4c01b77f304ebbb6e0486c2c39737e5ac69e19121ec"
  else
    url "https://github.com/tty-pt/nd-shop/releases/download/v1.0.3/nd-shop-1.0.3-brew-x86_64.tar.gz"
    sha256 "c81a84dd03de3f6430c9368110368cfc1f342183edd1d87589ad59b466a0b61e"
  end
  version "1.0.3"
  depends_on "libstele"
  depends_on "axil-nd"
  depends_on "libxylem"
  depends_on "nd-core"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
