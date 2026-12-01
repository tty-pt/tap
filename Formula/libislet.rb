class Libislet < Formula
  desc "libislet binary package"
  homepage "https://github.com/tty-pt/libislet"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libislet/releases/download/v1.7.0/libislet-1.7.0-brew-arm64.tar.gz"
    sha256 "ae67ce72fa8e5cc7f179a4f4b0308c4fb826fc40725173e06242da60c9b4867c"
  else
    url "https://github.com/tty-pt/libislet/releases/download/v1.7.0/libislet-1.7.0-brew-x86_64.tar.gz"
    sha256 "d273267fa673847611db723d5d23c760b6ef020c56f4de84454f097b2da7eb13"
  end
  version "1.7.0"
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
