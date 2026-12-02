class Libjarvis < Formula
  desc "libjarvis binary package"
  homepage "https://github.com/tty-pt/libjarvis"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libjarvis/releases/download/v1.1.4/libjarvis-1.1.4-brew-arm64.tar.gz"
    sha256 "3e2004d760e1d2a3bac624f70f059fc989048914c3ebaabf4f2b7f45e12e8841"
  else
    url "https://github.com/tty-pt/libjarvis/releases/download/v1.1.4/libjarvis-1.1.4-brew-x86_64.tar.gz"
    sha256 "92277f4021481e94f7626b4ec696c794c81c9c9ce6ba2a33192492fdcdfbb96d"
  end
  version "1.1.4"
  depends_on "libstele"
  depends_on "libcorm"
  depends_on "libxylem"
  depends_on "libstigma"
  depends_on "axil-auren"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
