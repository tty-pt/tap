class Liblamina < Formula
  desc "liblamina binary package"
  homepage "https://github.com/tty-pt/liblamina"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/liblamina/releases/download/v2.0.0/liblamina-2.0.0-brew-arm64.tar.gz"
    sha256 "da0badca4a774ff009c988d1357b69c41a2cb83c1ab5cf32f6fc62d7e9898839"
  else
    url "https://github.com/tty-pt/liblamina/releases/download/v2.0.0/liblamina-2.0.0-brew-x86_64.tar.gz"
    sha256 "e2f2773f0f346ffe61af8b11ff9d99d9c9dc8fe285e99e89fdb7756112c0d0c9"
  end
  version "2.0.0"
  depends_on "libstele"
  depends_on "libcorm"
  depends_on "glfw"
  depends_on "libpng"
  depends_on "xxhash"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
