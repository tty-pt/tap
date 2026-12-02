class NdDrink < Formula
  desc "nd-drink binary package"
  homepage "https://github.com/tty-pt/nd-drink"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-drink/releases/download/v1.0.9/nd-drink-1.0.9-brew-arm64.tar.gz"
    sha256 "085aa0b9859fa8f6aea7936f81ca87344055cf29cea2c655214cad16e06ab084"
  else
    url "https://github.com/tty-pt/nd-drink/releases/download/v1.0.9/nd-drink-1.0.9-brew-x86_64.tar.gz"
    sha256 "84f8f6af85f9ff109eb73d6241bdbfb336367ee083bd7c2855f803753b0316a7"
  end
  version "1.0.9"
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
