class NdSeat < Formula
  desc "nd-seat binary package"
  homepage "https://github.com/tty-pt/nd-seat"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-seat/releases/download/v1.0.4/nd-seat-1.0.4-brew-arm64.tar.gz"
    sha256 "60cc455bcda999f8b19b170e3f0013d00ac87c3db0fcaa4a4beaf7d758982b19"
  else
    url "https://github.com/tty-pt/nd-seat/releases/download/v1.0.4/nd-seat-1.0.4-brew-x86_64.tar.gz"
    sha256 "8a798aeac219132f8b8897386d4367fc959cbacfe70b01f7910522648b226150"
  end
  version "1.0.4"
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
