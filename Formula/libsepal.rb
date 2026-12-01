class Libsepal < Formula
  desc "libsepal binary package"
  homepage "https://github.com/tty-pt/libsepal"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libsepal/releases/download/v1.5.3/libsepal-1.5.3-brew-arm64.tar.gz"
    sha256 "52df9aab5d8e8741ea87d4ac8913348aa8e191c6e7dc1198712a6fb39fd968c4"
  else
    url "https://github.com/tty-pt/libsepal/releases/download/v1.5.3/libsepal-1.5.3-brew-x86_64.tar.gz"
    sha256 "a65ad42324238d11d9d85113e8e2d6517cf9cca531dd72650176f5e61ba9a1a7"
  end
  version "1.5.3"
  depends_on "libstele"
  depends_on "libcorm"
  depends_on "xxhash"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
