class LibhyleSource < Formula
  desc "libhyle-source binary package"
  homepage "https://github.com/tty-pt/libhyle-source"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libhyle-source/releases/download/v1.4.2/libhyle-source-1.4.2-brew-arm64.tar.gz"
    sha256 "17895817de0137325ac7c948944ea82c6f0639793b3f16cd4a94da3ae6da2fba"
  else
    url "https://github.com/tty-pt/libhyle-source/releases/download/v1.4.2/libhyle-source-1.4.2-brew-x86_64.tar.gz"
    sha256 "c9241e0fef003a8abb8d4f23e900a123c5c33daeac1053c3438d08727a33cc15"
  end
  version "1.4.2"
  depends_on "libstele"
  depends_on "libcorm"
  depends_on "liblemma"
  depends_on "libhyle"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
