class Libstigma < Formula
  desc "libstigma binary package"
  homepage "https://github.com/tty-pt/libstigma"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libstigma/releases/download/v0.2.3/libstigma-0.2.3-brew-arm64.tar.gz"
    sha256 "c6b3508c683a0e420144bcf82eeefc5b9b0b6927d4b6c526c8d0c10403823eaf"
  else
    url "https://github.com/tty-pt/libstigma/releases/download/v0.2.3/libstigma-0.2.3-brew-x86_64.tar.gz"
    sha256 "61798c6947d3878971ef9edaceae1a9cc1ee0394788584846ff538971571e15b"
  end
  version "0.2.3"
  depends_on "libstele"
  depends_on "cmake"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
