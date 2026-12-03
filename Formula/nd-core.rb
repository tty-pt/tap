class NdCore < Formula
  desc "nd-core binary package"
  homepage "https://github.com/tty-pt/nd-core"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-core/releases/download/v1.1.3/nd-core-1.1.3-brew-arm64.tar.gz"
    sha256 "48de67db4e28b2c81d3c9c304d73d3812c861f42efe4f39719cad37288e4f5d6"
  else
    url "https://github.com/tty-pt/nd-core/releases/download/v1.1.3/nd-core-1.1.3-brew-x86_64.tar.gz"
    sha256 "3968227cb92057b58248de4fbdd27fe76e7e1dcbc93ca995cb51f0b971243afe"
  end
  version "1.1.3"
  depends_on "libstele"
  depends_on "axil-nd"
  depends_on "libxylem"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
