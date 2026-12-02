class NdPlant < Formula
  desc "nd-plant binary package"
  homepage "https://github.com/tty-pt/nd-plant"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-plant/releases/download/v1.2.0/nd-plant-1.2.0-brew-arm64.tar.gz"
    sha256 "7037c760fc55193a4c4ea76be7aeb0bd5a32105769fd420b1995ff127df9b271"
  else
    url "https://github.com/tty-pt/nd-plant/releases/download/v1.2.0/nd-plant-1.2.0-brew-x86_64.tar.gz"
    sha256 "e4d71a6712945211f5b217ac2b997ce1c32d657439d72b757589d3aca6d4529f"
  end
  version "1.2.0"
  depends_on "libstele"
  depends_on "libcorm"
  depends_on "axil-nd"
  depends_on "libxylem"
  depends_on "nd-drink"
  depends_on "nd-core"
  depends_on "xxhash"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
