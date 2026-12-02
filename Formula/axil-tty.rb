class AxilTty < Formula
  desc "axil-tty binary package"
  homepage "https://github.com/tty-pt/axil-tty"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/axil-tty/releases/download/v1.7.1/axil-tty-1.7.1-brew-arm64.tar.gz"
    sha256 "b3ab915c5494d64febdd92259f1782f9e2f4a71f3d331f6ada942830dc079f8d"
  else
    url "https://github.com/tty-pt/axil-tty/releases/download/v1.7.1/axil-tty-1.7.1-brew-x86_64.tar.gz"
    sha256 "a167660b117e21c858f12b438514d929f2f9e5071bf0897297b185986536867d"
  end
  version "1.7.1"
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
