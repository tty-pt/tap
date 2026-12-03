class NdBiome < Formula
  desc "nd-biome binary package"
  homepage "https://github.com/tty-pt/nd-biome"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-biome/releases/download/v1.0.6/nd-biome-1.0.6-brew-arm64.tar.gz"
    sha256 "c62446e8dc39f552ab0367c556c1507cf365bd65b2dfeda94dfc63fe5f0c7a49"
  else
    url "https://github.com/tty-pt/nd-biome/releases/download/v1.0.6/nd-biome-1.0.6-brew-x86_64.tar.gz"
    sha256 "9f6655bb78900d237287712c331e170d757fc61d23dc621f1a6d75ebcbe76310"
  end
  version "1.0.6"
  depends_on "libstele"
  depends_on "axil-nd"
  depends_on "libxylem"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
