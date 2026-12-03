class Liblamina < Formula
  desc "liblamina binary package"
  homepage "https://github.com/tty-pt/liblamina"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/liblamina/releases/download/v1.4.1/liblamina-1.4.1-brew-arm64.tar.gz"
    sha256 "834705d59dec5e55e4e82146e2d64fedb24d5f655f5ce8e6ee15d04e90f3a50b"
  else
    url "https://github.com/tty-pt/liblamina/releases/download/v1.4.1/liblamina-1.4.1-brew-x86_64.tar.gz"
    sha256 "7648091e42161155313a646f931d75e55a9f139e5a5e2dcaf1de385ca36a25d5"
  end
  version "1.4.1"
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
