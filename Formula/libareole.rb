class Libareole < Formula
  desc "libareole binary package"
  homepage "https://github.com/tty-pt/libareole"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libareole/releases/download/v1.2.1/libareole-1.2.1-brew-arm64.tar.gz"
    sha256 "e30e4236db8cc016c56094472f4ce9eb2217d0ca55b2c82fc54c842caf281066"
  else
    url "https://github.com/tty-pt/libareole/releases/download/v1.2.1/libareole-1.2.1-brew-x86_64.tar.gz"
    sha256 "7ad4ed1593fb0242944b7dbd5a33781e371dc5f69b21de78fc9fa935a488a19e"
  end
  version "1.2.1"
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
