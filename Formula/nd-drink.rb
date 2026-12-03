class NdDrink < Formula
  desc "nd-drink binary package"
  homepage "https://github.com/tty-pt/nd-drink"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-drink/releases/download/v1.0.10/nd-drink-1.0.10-brew-arm64.tar.gz"
    sha256 "4ae30f57f372dc9221bd0e18644807f0ca5cbcb9cb91d596d4f496b120c95a13"
  else
    url "https://github.com/tty-pt/nd-drink/releases/download/v1.0.10/nd-drink-1.0.10-brew-x86_64.tar.gz"
    sha256 "9fe81177439729f954f72cac0e5780275d2df6ec275742cbab70a7d056d23dfb"
  end
  version "1.0.10"
  depends_on "libstele"
  depends_on "axil-nd"
  depends_on "libxylem"
  depends_on "nd-mortal"
  depends_on "nd-core"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
