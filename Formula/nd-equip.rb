class NdEquip < Formula
  desc "nd-equip binary package"
  homepage "https://github.com/tty-pt/nd-equip"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-equip/releases/download/v1.0.5/nd-equip-1.0.5-brew-arm64.tar.gz"
    sha256 "6b672a51a00e79945997ed4ea5c2844243a7a46eef65f4548a7de135a8dd424b"
  else
    url "https://github.com/tty-pt/nd-equip/releases/download/v1.0.5/nd-equip-1.0.5-brew-x86_64.tar.gz"
    sha256 "c2dffaf7c43fcf5a412e2346e39fa9571bc3a08e066b6efee7e4302c0159b352"
  end
  version "1.0.5"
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
