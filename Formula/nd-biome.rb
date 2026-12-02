class NdBiome < Formula
  desc "nd-biome binary package"
  homepage "https://github.com/tty-pt/nd-biome"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-biome/releases/download/v1.0.5/nd-biome-1.0.5-brew-arm64.tar.gz"
    sha256 "67ba70253cf05164b81eac5a6e77fa0667665a1c7935557f96fd056839f29f57"
  else
    url "https://github.com/tty-pt/nd-biome/releases/download/v1.0.5/nd-biome-1.0.5-brew-x86_64.tar.gz"
    sha256 "2f64a9539d8da8006695075cf000ce5b745002d8e8da3fcf8ea316d42ea8e5e8"
  end
  version "1.0.5"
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
