class AxilTty < Formula
  desc "axil-tty binary package"
  homepage "https://github.com/tty-pt/axil-tty"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/axil-tty/releases/download/v1.6.3/axil-tty-1.6.3-brew-arm64.tar.gz"
    sha256 "73fe423ca727618db4eec6e4938af07702bd5f6595a05e6f2cf4466c1cbb9923"
  else
    url "https://github.com/tty-pt/axil-tty/releases/download/v1.6.3/axil-tty-1.6.3-brew-x86_64.tar.gz"
    sha256 "47c6fd7f837c27b393abd7eb50a5f3c8b93a61feee2a9957fcee7f3439c42d36"
  end
  version "1.6.3"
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
