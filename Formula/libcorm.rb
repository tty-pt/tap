class Libcorm < Formula
  desc "libcorm binary package"
  homepage "https://github.com/tty-pt/libcorm"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libcorm/releases/download/v2.5.2/libcorm-2.5.2-brew-arm64.tar.gz"
    sha256 "918ab6a7a3ebab2e0afafbb3ce0eab4c6da9409b1f906f949709a48fb87cd8ff"
  else
    url "https://github.com/tty-pt/libcorm/releases/download/v2.5.2/libcorm-2.5.2-brew-x86_64.tar.gz"
    sha256 "f612abbdd59b16f43cac98b9412d641d75e4a84dfbfc503cc3f48c89770896c3"
  end
  version "2.5.2"
  depends_on "libstele"
  depends_on "xxhash"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
