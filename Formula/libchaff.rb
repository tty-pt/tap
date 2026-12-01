class Libchaff < Formula
  desc "libchaff binary package"
  homepage "https://github.com/tty-pt/libchaff"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libchaff/releases/download/v1.2.0/libchaff-1.2.0-brew-arm64.tar.gz"
    sha256 "eadde026c7dcc54da56ac88e7c4cfe592033bb02fcd4743f21ec763685564e07"
  else
    url "https://github.com/tty-pt/libchaff/releases/download/v1.2.0/libchaff-1.2.0-brew-x86_64.tar.gz"
    sha256 "9bb2a348df5741755b3d37f49f75db5855b2c4eba1b86333a01f51c2d26e9d8a"
  end
  version "1.2.0"
  depends_on "libstele"
  depends_on "xxhash"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
