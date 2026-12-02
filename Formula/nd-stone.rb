class NdStone < Formula
  desc "nd-stone binary package"
  homepage "https://github.com/tty-pt/nd-stone"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-stone/releases/download/v1.0.4/nd-stone-1.0.4-brew-arm64.tar.gz"
    sha256 "4e4f3772a2992dddc0770bd69cb6f911ca917a050d5e57e2fb33f4c5078312ac"
  else
    url "https://github.com/tty-pt/nd-stone/releases/download/v1.0.4/nd-stone-1.0.4-brew-x86_64.tar.gz"
    sha256 "51b275516271e1d1f1eaa669900f843a9eb02d031ada62f83bcb250506cf641f"
  end
  version "1.0.4"
  depends_on "libstele"
  depends_on "libcorm"
  depends_on "axil-nd"
  depends_on "libxylem"
  depends_on "nd-core"
  depends_on "xxhash"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
