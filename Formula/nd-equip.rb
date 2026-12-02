class NdEquip < Formula
  desc "nd-equip binary package"
  homepage "https://github.com/tty-pt/nd-equip"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-equip/releases/download/v1.0.4/nd-equip-1.0.4-brew-arm64.tar.gz"
    sha256 "e2fdc86579b7128833ab14a69eb208af7de22b46f54419a19d276845855fee4b"
  else
    url "https://github.com/tty-pt/nd-equip/releases/download/v1.0.4/nd-equip-1.0.4-brew-x86_64.tar.gz"
    sha256 "1ed0647c317129661a99c9ff8a66dace351a2e8a9e868592f91bddc77e0936a0"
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
