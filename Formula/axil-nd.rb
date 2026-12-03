class AxilNd < Formula
  desc "axil-nd binary package"
  homepage "https://github.com/tty-pt/axil-nd"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/axil-nd/releases/download/v1.4.6/axil-nd-1.4.6-brew-arm64.tar.gz"
    sha256 "b81e8a9c8a9b6e2041275e92851382c63ff780b5677751b0129d1e7b941d7630"
  else
    url "https://github.com/tty-pt/axil-nd/releases/download/v1.4.6/axil-nd-1.4.6-brew-x86_64.tar.gz"
    sha256 "c5dc15b18a5c2561a6c79dcb981ed187fd0263784df56802c2286ef6ee2d4739"
  end
  version "1.4.6"
  depends_on "axil"
  depends_on "libcorm"
  depends_on "libxylem"
  depends_on "libislet"
  depends_on "libstele"
  depends_on "axil-tty"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
