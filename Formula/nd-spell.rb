class NdSpell < Formula
  desc "nd-spell binary package"
  homepage "https://github.com/tty-pt/nd-spell"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-spell/releases/download/v1.0.10/nd-spell-1.0.10-brew-arm64.tar.gz"
    sha256 "93e72ae8fafc5dd105bc236069ee3c6e869feff37b3c2b14352659d52758f0c4"
  else
    url "https://github.com/tty-pt/nd-spell/releases/download/v1.0.10/nd-spell-1.0.10-brew-x86_64.tar.gz"
    sha256 "142ff2bd19662fdbff06177a2190127462a77f2396cc8f9770c01ff0d744671c"
  end
  version "1.0.10"
  depends_on "libstele"
  depends_on "axil-nd"
  depends_on "libxylem"
  depends_on "nd-attr"
  depends_on "nd-fight"
  depends_on "nd-mortal"
  depends_on "nd-seat"
  depends_on "nd-equip"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
