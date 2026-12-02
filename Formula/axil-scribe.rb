class AxilScribe < Formula
  desc "axil-scribe binary package"
  homepage "https://github.com/tty-pt/axil-scribe"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/axil-scribe/releases/download/v0.1.6/axil-scribe-0.1.6-brew-arm64.tar.gz"
    sha256 "10f647056bee21451fedf1a211d5dd5aa49ee92b21703752fe9097423d80168a"
  else
    url "https://github.com/tty-pt/axil-scribe/releases/download/v0.1.6/axil-scribe-0.1.6-brew-x86_64.tar.gz"
    sha256 "38ddc4de289ac94ab4798c8ceebe57498b0469747f5b9e5592753859bf657653"
  end
  version "0.1.6"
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
