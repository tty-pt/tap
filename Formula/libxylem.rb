class Libxylem < Formula
  desc "libxylem binary package"
  homepage "https://github.com/tty-pt/libxylem"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libxylem/releases/download/v1.9.3/libxylem-1.9.3-brew-arm64.tar.gz"
    sha256 "67d6531c799e28bc67ef2ff715cff8413ca67868ca4976bc9069847e1a8343c1"
  else
    url "https://github.com/tty-pt/libxylem/releases/download/v1.9.3/libxylem-1.9.3-brew-x86_64.tar.gz"
    sha256 "8701379b128aef634f7ff54857d07c8ac9198b1da48fc4c6568b32af81a86847"
  end
  version "1.9.3"
  depends_on "libstele"
  depends_on "libcorm"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
