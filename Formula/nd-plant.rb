class NdPlant < Formula
  desc "nd-plant binary package"
  homepage "https://github.com/tty-pt/nd-plant"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-plant/releases/download/v1.2.1/nd-plant-1.2.1-brew-arm64.tar.gz"
    sha256 "bedf48d000f789c4b678ca1b53e02615bd49298b155e605a91174540540323c6"
  else
    url "https://github.com/tty-pt/nd-plant/releases/download/v1.2.1/nd-plant-1.2.1-brew-x86_64.tar.gz"
    sha256 "2e65af46924dde00fd9d7584122f896328c142bf00bbb1e3beb381e61ff52419"
  end
  version "1.2.1"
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
