class Libstigma < Formula
  desc "libstigma binary package"
  homepage "https://github.com/tty-pt/libstigma"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libstigma/releases/download/v0.3.0/libstigma-0.3.0-brew-arm64.tar.gz"
    sha256 "cc6a2a999cf62a7130ebe752da56c447dd354de988657f4c7f4174c2c69b9827"
  else
    url "https://github.com/tty-pt/libstigma/releases/download/v0.3.0/libstigma-0.3.0-brew-x86_64.tar.gz"
    sha256 "02d61c522c582462de469eb876081141c6efeb327442a3539af0b709ee4ac014"
  end
  version "0.3.0"
  depends_on "libstele"
  depends_on "cmake"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
