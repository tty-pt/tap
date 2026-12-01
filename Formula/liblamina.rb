class Liblamina < Formula
  desc "liblamina binary package"
  homepage "https://github.com/tty-pt/liblamina"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/liblamina/releases/download/v1.2.2/liblamina-1.2.2-brew-arm64.tar.gz"
    sha256 "1797206d27ff23dbf1fe11421e044000dd8c7993d97e89ac9102ba868bf921e4"
  else
    url "https://github.com/tty-pt/liblamina/releases/download/v1.2.2/liblamina-1.2.2-brew-x86_64.tar.gz"
    sha256 "d1ddc817b5fee8110845b071768e6c1e1a20e122d3ef6cc07ee60a61be11217f"
  end
  version "1.2.2"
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
