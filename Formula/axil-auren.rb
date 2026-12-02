class AxilAuren < Formula
  desc "axil-auren binary package"
  homepage "https://github.com/tty-pt/axil-auren"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/axil-auren/releases/download/v1.6.6/axil-auren-1.6.6-brew-arm64.tar.gz"
    sha256 "7615be86fe0525278e7ba03017a7302018aa08b2fc0b716a0059146e4109c8b5"
  else
    url "https://github.com/tty-pt/axil-auren/releases/download/v1.6.6/axil-auren-1.6.6-brew-x86_64.tar.gz"
    sha256 "99137c499e0232445f3526af9b1cc17c9020a277ec35bd32d84d661fcd2dc4c9"
  end
  version "1.6.6"
  depends_on "axil"
  depends_on "libxylem"
  depends_on "libstele"
  depends_on "libcorm"
  depends_on "libsepal"
  depends_on "cmake"
  depends_on "libomp"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
