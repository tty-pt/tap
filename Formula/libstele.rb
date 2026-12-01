class Libstele < Formula
  desc "libstele binary package"
  homepage "https://github.com/tty-pt/libstele"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libstele/releases/download/v1.9.1/libstele-1.9.1-brew-arm64.tar.gz"
    sha256 "6a76daa3c6914493f20c826f70d3f0bc3ed7ecc4d47b380f83cf5a7d0e531803"
  else
    url "https://github.com/tty-pt/libstele/releases/download/v1.9.1/libstele-1.9.1-brew-x86_64.tar.gz"
    sha256 "cdf36b63d0781695f600e1d0e96f9ed666611d79646fc037f185c0da42b8b7cb"
  end
  version "1.9.1"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
