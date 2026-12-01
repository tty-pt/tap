class Libxylem < Formula
  desc "libxylem binary package"
  homepage "https://github.com/tty-pt/libxylem"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libxylem/releases/download/v1.9.0/libxylem-1.9.0-brew-arm64.tar.gz"
    sha256 "28b0261d0138cce8203b916bdfcf491ac6ede19b1614786381c682bd2af7cf39"
  else
    url "https://github.com/tty-pt/libxylem/releases/download/v1.9.0/libxylem-1.9.0-brew-x86_64.tar.gz"
    sha256 "b834687661f384f91fad37cab2111af43abf4032b5b39e72f24b162fd3c2aca9"
  end
  version "1.9.0"
  depends_on "libstele"
  depends_on "libcorm"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
