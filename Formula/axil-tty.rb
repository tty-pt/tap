class AxilTty < Formula
  desc "axil-tty binary package"
  homepage "https://github.com/tty-pt/axil-tty"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/axil-tty/releases/download/v1.6.5/axil-tty-1.6.5-brew-arm64.tar.gz"
    sha256 "fe3f9b0f44c09ecaf8a1d5913066cb58e54784483ee2c4f26719531a4398bdb8"
  else
    url "https://github.com/tty-pt/axil-tty/releases/download/v1.6.5/axil-tty-1.6.5-brew-x86_64.tar.gz"
    sha256 "ceea67283c9fcb8466219602d54510c8c1cfff85953d92a9cc48969f115bd0ff"
  end
  version "1.6.5"
  depends_on "axil"
  depends_on "libcorm"
  depends_on "libxylem"
  depends_on "libstele"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
