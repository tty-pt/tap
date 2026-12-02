class Liblamina < Formula
  desc "liblamina binary package"
  homepage "https://github.com/tty-pt/liblamina"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/liblamina/releases/download/v1.2.5/liblamina-1.2.5-brew-arm64.tar.gz"
    sha256 "00e0e87b358aa45889594203cb51ae056a7fac46180a3e636ce5d67495a10ef4"
  else
    url "https://github.com/tty-pt/liblamina/releases/download/v1.2.5/liblamina-1.2.5-brew-x86_64.tar.gz"
    sha256 "09bbd7117ad7980086fb53c57a59e1dbd2f55a994c0e28178522b2ad4dfc9b75"
  end
  version "1.2.5"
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
