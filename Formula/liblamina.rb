class Liblamina < Formula
  desc "liblamina binary package"
  homepage "https://github.com/tty-pt/liblamina"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/liblamina/releases/download/v1.3.1/liblamina-1.3.1-brew-arm64.tar.gz"
    sha256 "1336b1ed6fdb8095ac0beffb8c91ab516a904c6cf43125cc165a3154c7ab3ce0"
  else
    url "https://github.com/tty-pt/liblamina/releases/download/v1.3.1/liblamina-1.3.1-brew-x86_64.tar.gz"
    sha256 "de0e55ca72b85ccb8ff8f44adbb38f2357f7aa2c2050c67f65cd56bd192831e6"
  end
  version "1.3.1"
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
