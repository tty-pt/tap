class NdShop < Formula
  desc "nd-shop binary package"
  homepage "https://github.com/tty-pt/nd-shop"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-shop/releases/download/v1.0.4/nd-shop-1.0.4-brew-arm64.tar.gz"
    sha256 "e760919d45692e881e41d2137c7990d20ab673d4d1507909f519e92e2c625f91"
  else
    url "https://github.com/tty-pt/nd-shop/releases/download/v1.0.4/nd-shop-1.0.4-brew-x86_64.tar.gz"
    sha256 "f9e5ff09d342fd9ec581444efee022719901e345db02cecc09f2b8204ca767a6"
  end
  version "1.0.4"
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
