class Libbud < Formula
  desc "libbud binary package"
  homepage "https://github.com/tty-pt/libbud"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libbud/releases/download/v1.4.5/libbud-1.4.5-brew-arm64.tar.gz"
    sha256 "48939baa48fd8a3f700b95a5519d7b8a189329108a44ead1461e3f90fc50cf99"
  else
    url "https://github.com/tty-pt/libbud/releases/download/v1.4.5/libbud-1.4.5-brew-x86_64.tar.gz"
    sha256 "e44dc4098e2fdd2c9a4c3e9540ec60eb26e49c4b7758c30e87715ac6e14a877d"
  end
  version "1.4.5"
  depends_on "libstele"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
