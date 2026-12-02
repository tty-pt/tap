class NdSpell < Formula
  desc "nd-spell binary package"
  homepage "https://github.com/tty-pt/nd-spell"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-spell/releases/download/v1.0.9/nd-spell-1.0.9-brew-arm64.tar.gz"
    sha256 "3ec2ebd34788b29d21c6c66b607de51a1d412c8fca4c849024f613a6ba15d0fa"
  else
    url "https://github.com/tty-pt/nd-spell/releases/download/v1.0.9/nd-spell-1.0.9-brew-x86_64.tar.gz"
    sha256 "17c7f84a19387980596ada42f3fb9755f46464ae30ef8f1b52b3957692ab39f2"
  end
  version "1.0.9"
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
