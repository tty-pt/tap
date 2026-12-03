class NdAttr < Formula
  desc "nd-attr binary package"
  homepage "https://github.com/tty-pt/nd-attr"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-attr/releases/download/v1.0.4/nd-attr-1.0.4-brew-arm64.tar.gz"
    sha256 "cdb97eb1ec04a1242e5e2e946733845e534e2c0d7a003d7f307fc69a55f7efe2"
  else
    url "https://github.com/tty-pt/nd-attr/releases/download/v1.0.4/nd-attr-1.0.4-brew-x86_64.tar.gz"
    sha256 "56315694c9febb237a3e434f2d11c08e475dbf6965a85348f415e108b24370e2"
  end
  version "1.0.4"
  depends_on "libstele"
  depends_on "axil-nd"
  depends_on "libxylem"
  depends_on "nd-level"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
