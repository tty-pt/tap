class AxilNd < Formula
  desc "axil-nd binary package"
  homepage "https://github.com/tty-pt/axil-nd"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/axil-nd/releases/download/v1.4.3/axil-nd-1.4.3-brew-arm64.tar.gz"
    sha256 "1c92f4d3335ac1a462a569612ef8fae723c8ef63cd7e6fa7bd040125946759cb"
  else
    url "https://github.com/tty-pt/axil-nd/releases/download/v1.4.3/axil-nd-1.4.3-brew-x86_64.tar.gz"
    sha256 "c8f568e4867788ec336f9897f75f15bb0f159c27f5494f78e5230756c49c3634"
  end
  version "1.4.3"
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
