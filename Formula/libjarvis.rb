class Libjarvis < Formula
  desc "libjarvis binary package"
  homepage "https://github.com/tty-pt/libjarvis"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libjarvis/releases/download/v1.1.6/libjarvis-1.1.6-brew-arm64.tar.gz"
    sha256 "dbe3244e8c06d63310f770d82c33936d0b582a74af28b4ba3ea5c87849d86ecd"
  else
    url "https://github.com/tty-pt/libjarvis/releases/download/v1.1.6/libjarvis-1.1.6-brew-x86_64.tar.gz"
    sha256 "3d7f0e773b04e48587c2a17feb35a548c9e0877b7c2a54972258cda6584b212d"
  end
  version "1.1.6"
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
