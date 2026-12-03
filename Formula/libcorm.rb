class Libcorm < Formula
  desc "libcorm binary package"
  homepage "https://github.com/tty-pt/libcorm"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libcorm/releases/download/v2.5.3/libcorm-2.5.3-brew-arm64.tar.gz"
    sha256 "bdf0d83150b4962c453493b244159800015eb561a3aaea53b081c78fbf3d6085"
  else
    url "https://github.com/tty-pt/libcorm/releases/download/v2.5.3/libcorm-2.5.3-brew-x86_64.tar.gz"
    sha256 "6cf8d3f7f0df684755c858504e698d8661024f7ac00df5d91577cfeb5db0108b"
  end
  version "2.5.3"
  depends_on "libstele"
  depends_on "xxhash"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
