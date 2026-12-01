class Libstele < Formula
  desc "libstele binary package"
  homepage "https://github.com/tty-pt/libstele"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libstele/releases/download/v1.9.2/libstele-1.9.2-brew-arm64.tar.gz"
    sha256 "a3aa8ef8212cb4c708f3e54b5d6507d8c9b2e237cebf1d8b9674c4648d1a7188"
  else
    url "https://github.com/tty-pt/libstele/releases/download/v1.9.2/libstele-1.9.2-brew-x86_64.tar.gz"
    sha256 "2f3c3a0274924785995655f103d612eb6ca74422f3c39244a6bd74a67410916f"
  end
  version "1.9.2"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
