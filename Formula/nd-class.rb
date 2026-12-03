class NdClass < Formula
  desc "nd-class binary package"
  homepage "https://github.com/tty-pt/nd-class"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-class/releases/download/v1.0.5/nd-class-1.0.5-brew-arm64.tar.gz"
    sha256 "336530dc6366889ee6e5b41eb4257d042da0c77931b2184f37447ed6c5201545"
  else
    url "https://github.com/tty-pt/nd-class/releases/download/v1.0.5/nd-class-1.0.5-brew-x86_64.tar.gz"
    sha256 "64e67faaec877098343be34a464c84c751126ca42e9d568f1e29a1d6b088400f"
  end
  version "1.0.5"
  depends_on "libstele"
  depends_on "axil-nd"
  depends_on "libxylem"
  depends_on "nd-level"
  depends_on "nd-attr"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
