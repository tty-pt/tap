class Liblamina < Formula
  desc "liblamina binary package"
  homepage "https://github.com/tty-pt/liblamina"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/liblamina/releases/download/v2.0.1/liblamina-2.0.1-brew-arm64.tar.gz"
    sha256 "b868abbff0bba3424fb3621d6214263a913dc4f0f936e027670654234fe7b9aa"
  else
    url "https://github.com/tty-pt/liblamina/releases/download/v2.0.1/liblamina-2.0.1-brew-x86_64.tar.gz"
    sha256 "1d264fd84c7ad7dfa5b9a38314cb0cfc2c66c6775899c845af4b5573ae017ad1"
  end
  version "2.0.1"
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
