class AxilNd < Formula
  desc "axil-nd binary package"
  homepage "https://github.com/tty-pt/axil-nd"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/axil-nd/releases/download/v1.4.4/axil-nd-1.4.4-brew-arm64.tar.gz"
    sha256 "e39b87b36e7fd8b23daeaf8d2336a2a899f0e4c4673a1595bd767087b041c7de"
  else
    url "https://github.com/tty-pt/axil-nd/releases/download/v1.4.4/axil-nd-1.4.4-brew-x86_64.tar.gz"
    sha256 "04d08a7b3798e9e1bff5c38b9426543a0952d666ee43afeb549ba23307802f9d"
  end
  version "1.4.4"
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
