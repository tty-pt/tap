class NdMortal < Formula
  desc "nd-mortal binary package"
  homepage "https://github.com/tty-pt/nd-mortal"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-mortal/releases/download/v1.0.5/nd-mortal-1.0.5-brew-arm64.tar.gz"
    sha256 "aafc53e9474db1355697d4ab2e48419fcbd6fb010a73f3c9c24728d50d05b75e"
  else
    url "https://github.com/tty-pt/nd-mortal/releases/download/v1.0.5/nd-mortal-1.0.5-brew-x86_64.tar.gz"
    sha256 "520764d73bc6935f2e01b2b6117b177065035b8761e668e11c0173f192621bb0"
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
