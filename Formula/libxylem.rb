class Libxylem < Formula
  desc "libxylem binary package"
  homepage "https://github.com/tty-pt/libxylem"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libxylem/releases/download/v1.9.4/libxylem-1.9.4-brew-arm64.tar.gz"
    sha256 "54caac3c350ca3b4975520c9779e0600952a3146fa0c36b88e06234bc7f9f55a"
  else
    url "https://github.com/tty-pt/libxylem/releases/download/v1.9.4/libxylem-1.9.4-brew-x86_64.tar.gz"
    sha256 "9d4090279d2923a21b762413e90d0d94b9820eaf906aa5ab4d080d09563c3609"
  end
  version "1.9.4"
  depends_on "libstele"
  depends_on "libcorm"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
