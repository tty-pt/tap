class LibhyleBud < Formula
  desc "libhyle-bud binary package"
  homepage "https://github.com/tty-pt/libhyle-bud"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libhyle-bud/releases/download/v1.2.3/libhyle-bud-1.2.3-brew-arm64.tar.gz"
    sha256 "15ca61b50dfcfd6978cbb22f062707ded6ae03341e4ea1ad044438609cde67c2"
  else
    url "https://github.com/tty-pt/libhyle-bud/releases/download/v1.2.3/libhyle-bud-1.2.3-brew-x86_64.tar.gz"
    sha256 "8503dc7fcc578fdfdfde18ea3a2b9a959b857f86928291434c9553e7a7204046"
  end
  version "1.2.3"
  depends_on "libstele"
  depends_on "libcorm"
  depends_on "libhyle"
  depends_on "libbud"
  depends_on "libhyle-source"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
