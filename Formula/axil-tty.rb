class AxilTty < Formula
  desc "axil-tty binary package"
  homepage "https://github.com/tty-pt/axil-tty"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/axil-tty/releases/download/v1.6.6/axil-tty-1.6.6-brew-arm64.tar.gz"
    sha256 "987ef9609b5f28035df6176e7e8e2565ac2f0133f6e9d107a8de65e64392edbd"
  else
    url "https://github.com/tty-pt/axil-tty/releases/download/v1.6.6/axil-tty-1.6.6-brew-x86_64.tar.gz"
    sha256 "8e84258cce3f73cbc98e19ef3276ef614489ff5c73e06abc8332edccabe5c1ec"
  end
  version "1.6.6"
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
