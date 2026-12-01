class Libbud < Formula
  desc "libbud binary package"
  homepage "https://github.com/tty-pt/libbud"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libbud/releases/download/v1.4.2/libbud-1.4.2-brew-arm64.tar.gz"
    sha256 "c973e16613e9855eb9c5786a08ccc9df57420c4550a59db7250e54d505c20121"
  else
    url "https://github.com/tty-pt/libbud/releases/download/v1.4.2/libbud-1.4.2-brew-x86_64.tar.gz"
    sha256 "f06fa91a6fbda0c808d27d1ff3c4d076fb2d4df1222a1614b52e0b1e8c661fcb"
  end
  version "1.4.2"
  depends_on "libstele"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
