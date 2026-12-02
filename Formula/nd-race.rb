class NdRace < Formula
  desc "nd-race binary package"
  homepage "https://github.com/tty-pt/nd-race"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-race/releases/download/v1.0.3/nd-race-1.0.3-brew-arm64.tar.gz"
    sha256 "fccb495eefa6244a713108c8b4cceeebf4d3a445815a7a5c3d40a6c026547853"
  else
    url "https://github.com/tty-pt/nd-race/releases/download/v1.0.3/nd-race-1.0.3-brew-x86_64.tar.gz"
    sha256 "665fe24779eac970cdcf0b3eb6a7234dbb890321b8b24b7fd3deb00a4b539aa5"
  end
  version "1.0.3"
  depends_on "libstele"
  depends_on "axil-nd"
  depends_on "libxylem"
  depends_on "nd-attr"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
