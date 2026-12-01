class Libpitch < Formula
  desc "libpitch binary package"
  homepage "https://github.com/tty-pt/libpitch"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libpitch/releases/download/v1.0.2/libpitch-1.0.2-brew-arm64.tar.gz"
    sha256 "0e8b006d199b53bb2600792526d22478b4dfa6dc9dc15772b6134f43867cb8ff"
  else
    url "https://github.com/tty-pt/libpitch/releases/download/v1.0.2/libpitch-1.0.2-brew-x86_64.tar.gz"
    sha256 "3e658e76acfe5d73e63431987dafa11db4601a277f4147e5a6be5be142399264"
  end
  version "1.0.2"
  depends_on "libstele"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
