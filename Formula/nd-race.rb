class NdRace < Formula
  desc "nd-race binary package"
  homepage "https://github.com/tty-pt/nd-race"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-race/releases/download/v1.0.4/nd-race-1.0.4-brew-arm64.tar.gz"
    sha256 "f5b622378a1e6df84bf459b4cda0fea98f238aa2bcce7b08e4eb6528a41bb4f4"
  else
    url "https://github.com/tty-pt/nd-race/releases/download/v1.0.4/nd-race-1.0.4-brew-x86_64.tar.gz"
    sha256 "dfa90677915264f8e75599eb1d1ea97083a99f01e21006f018d8c82ce6ac4cec"
  end
  version "1.0.4"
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
