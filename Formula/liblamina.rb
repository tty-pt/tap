class Liblamina < Formula
  desc "liblamina binary package"
  homepage "https://github.com/tty-pt/liblamina"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/liblamina/releases/download/v1.3.0/liblamina-1.3.0-brew-arm64.tar.gz"
    sha256 "c9f47bc7177d03182a44137a485ee68f124eaf5eadf878478ddaa57a13c56ea0"
  else
    url "https://github.com/tty-pt/liblamina/releases/download/v1.3.0/liblamina-1.3.0-brew-x86_64.tar.gz"
    sha256 "d7228fab1b43e1c5eedf4ca35148fab5a0162deb8c1ff58071839354b05f318c"
  end
  version "1.3.0"
  depends_on "libstele"
  depends_on "libcorm"
  depends_on "glfw"
  depends_on "libpng"
  depends_on "freetype"
  depends_on "xxhash"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
