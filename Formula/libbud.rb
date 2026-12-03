class Libbud < Formula
  desc "libbud binary package"
  homepage "https://github.com/tty-pt/libbud"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libbud/releases/download/v1.4.4/libbud-1.4.4-brew-arm64.tar.gz"
    sha256 "790fc77fca03124243899bf4c0edd48b3a4af599a35de205ccd18559bd11b327"
  else
    url "https://github.com/tty-pt/libbud/releases/download/v1.4.4/libbud-1.4.4-brew-x86_64.tar.gz"
    sha256 "4595aae480a758c2be27e11a5c95898a28e337c620b11e927dfad8b37ad2f4f3"
  end
  version "1.4.4"
  depends_on "libstele"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
