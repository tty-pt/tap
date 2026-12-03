class Libislet < Formula
  desc "libislet binary package"
  homepage "https://github.com/tty-pt/libislet"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libislet/releases/download/v1.7.2/libislet-1.7.2-brew-arm64.tar.gz"
    sha256 "3dc1f0d3983394eb1f38aee46842e476b793aa97037114de1a2a679dfda2d367"
  else
    url "https://github.com/tty-pt/libislet/releases/download/v1.7.2/libislet-1.7.2-brew-x86_64.tar.gz"
    sha256 "8a0e0f58d52d3cf7322d5bba405a97c8e6b2af6f670de3be631dc4bee54cfd39"
  end
  version "1.7.2"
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
