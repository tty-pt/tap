class NdMortal < Formula
  desc "nd-mortal binary package"
  homepage "https://github.com/tty-pt/nd-mortal"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-mortal/releases/download/v1.0.4/nd-mortal-1.0.4-brew-arm64.tar.gz"
    sha256 "a5091b19b5bbb304c9ba1bad72061624b2e68e9dec81a405ab42acf9b0399c0c"
  else
    url "https://github.com/tty-pt/nd-mortal/releases/download/v1.0.4/nd-mortal-1.0.4-brew-x86_64.tar.gz"
    sha256 "03c4ad57148a8554f68c8d8ad1bcf60e2b55cbc2c1cbbda5c4a7ac47a6a35c45"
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
