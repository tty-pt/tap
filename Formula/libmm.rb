class Libmm < Formula
  desc "libmm binary package"
  homepage "https://github.com/tty-pt/libmm"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libmm/releases/download/v1.1.1/libmm-1.1.1-brew-arm64.tar.gz"
    sha256 "8b7438268b5f14f169e2bbda75ceda03626417d58a26494b025396380da4c776"
  else
    url "https://github.com/tty-pt/libmm/releases/download/v1.1.1/libmm-1.1.1-brew-x86_64.tar.gz"
    sha256 "e9863f5a11cf340096cc516bc4322f82446b2d95a77222a2b2cf9e4bd61a507b"
  end
  version "1.1.1"
  depends_on "libstele"
  depends_on "libcorm"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
