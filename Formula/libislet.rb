class Libislet < Formula
  desc "libislet binary package"
  homepage "https://github.com/tty-pt/libislet"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libislet/releases/download/v1.7.1/libislet-1.7.1-brew-arm64.tar.gz"
    sha256 "db599a061caf4f8453cd9cdd19d3eb628b228c0f0d3d049a80b9398e8a9cd42d"
  else
    url "https://github.com/tty-pt/libislet/releases/download/v1.7.1/libislet-1.7.1-brew-x86_64.tar.gz"
    sha256 "080e1aef52653a00f6be577583e040bf9ca80c9b6acb29e7522ac4a4c86b5e51"
  end
  version "1.7.1"
  depends_on "libstele"
  depends_on "libcorm"
  depends_on "xxhash"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
