class Libareole < Formula
  desc "libareole binary package"
  homepage "https://github.com/tty-pt/libareole"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libareole/releases/download/v1.3.0/libareole-1.3.0-brew-arm64.tar.gz"
    sha256 "5e02dd38bb211923442f5e2da576c24afde2c0f950426efc54f70944676c8a91"
  else
    url "https://github.com/tty-pt/libareole/releases/download/v1.3.0/libareole-1.3.0-brew-x86_64.tar.gz"
    sha256 "763e97375f11561d119798084c284b2c29e494a3a6bff5f0bc0a76a8bcd86c39"
  end
  version "1.3.0"
  depends_on "libstele"
  depends_on "libcorm"
  depends_on "libislet"
  depends_on "xxhash"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
