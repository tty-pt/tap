class LibhyleBud < Formula
  desc "libhyle-bud binary package"
  homepage "https://github.com/tty-pt/libhyle-bud"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libhyle-bud/releases/download/v1.2.2/libhyle-bud-1.2.2-brew-arm64.tar.gz"
    sha256 "b6cd1b69a81530faa8a867eaa594b69a5f3d7fb0e27f6b4c9980b9bc9357f127"
  else
    url "https://github.com/tty-pt/libhyle-bud/releases/download/v1.2.2/libhyle-bud-1.2.2-brew-x86_64.tar.gz"
    sha256 "9d171768acef5795fadde0b3e34b53be6c12dfaae55e06ef140a3d53a691b26b"
  end
  version "1.2.2"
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
