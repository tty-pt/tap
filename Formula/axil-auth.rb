class AxilAuth < Formula
  desc "axil-auth binary package"
  homepage "https://github.com/tty-pt/axil-auth"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/axil-auth/releases/download/v1.4.1/axil-auth-1.4.1-brew-arm64.tar.gz"
    sha256 "be035ea839a6c8f284c249866a4f0a646d3068d1078aeecba8ae605c612eec40"
  else
    url "https://github.com/tty-pt/axil-auth/releases/download/v1.4.1/axil-auth-1.4.1-brew-x86_64.tar.gz"
    sha256 "0b682dd24216e4151bd9bb5596d489759d1d5682d1ec606909f29f6eb173f460"
  end
  version "1.4.1"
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
