class AxilScribe < Formula
  desc "axil-scribe binary package"
  homepage "https://github.com/tty-pt/axil-scribe"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/axil-scribe/releases/download/v0.1.4/axil-scribe-0.1.4-brew-arm64.tar.gz"
    sha256 "3b0dd5dca4bc98ad7bde0d11a88cf4e497290ad130c96c1fa9d87a76f8fab0fc"
  else
    url "https://github.com/tty-pt/axil-scribe/releases/download/v0.1.4/axil-scribe-0.1.4-brew-x86_64.tar.gz"
    sha256 "e97baed1ff625f3503ebe8ed5bb6f434009665a3006d1d499a3b3a3e1666dd29"
  end
  version "0.1.4"
  depends_on "axil"
  depends_on "libxylem"
  depends_on "libstele"
  depends_on "libcorm"
  depends_on "liblemma"
  depends_on "libhyle"
  depends_on "libbud"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
