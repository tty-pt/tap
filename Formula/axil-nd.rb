class AxilNd < Formula
  desc "axil-nd binary package"
  homepage "https://github.com/tty-pt/axil-nd"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/axil-nd/releases/download/v1.4.1/axil-nd-1.4.1-brew-arm64.tar.gz"
    sha256 "8fc6cbbe594ceb7e4e3ea6addff3962622a0f2832278ed1d4c3a26c29a2f2e02"
  else
    url "https://github.com/tty-pt/axil-nd/releases/download/v1.4.1/axil-nd-1.4.1-brew-x86_64.tar.gz"
    sha256 "8a0519e19af65cb639221b0efc076c47370657493f0132a6c8fd307ed00003e2"
  end
  version "1.4.1"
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
