class NdSeat < Formula
  desc "nd-seat binary package"
  homepage "https://github.com/tty-pt/nd-seat"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-seat/releases/download/v1.0.5/nd-seat-1.0.5-brew-arm64.tar.gz"
    sha256 "078cc26bec2d675c022a409f1468db7de899bbc2038be65cc03d54d685177f47"
  else
    url "https://github.com/tty-pt/nd-seat/releases/download/v1.0.5/nd-seat-1.0.5-brew-x86_64.tar.gz"
    sha256 "1ef62cca359463ff7fea54ea0b451c18c6124fc24ff5b9f3c41bf5abf40f9ed9"
  end
  version "1.0.5"
  depends_on "libstele"
  depends_on "axil-nd"
  depends_on "libxylem"
  depends_on "nd-fight"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
