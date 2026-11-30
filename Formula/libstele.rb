class Libstele < Formula
  desc "libstele binary package"
  homepage "https://github.com/tty-pt/libstele"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libstele/releases/download/v1.8.0/libstele-1.8.0-brew-arm64.tar.gz"
    sha256 "76a078d9566a12619603ed745eaaa30b6103abd8b77dbb6c6f028b8669f5647c"
  else
    url "https://github.com/tty-pt/libstele/releases/download/v1.8.0/libstele-1.8.0-brew-x86_64.tar.gz"
    sha256 "eb7f3aa61e915b3aa2fece3d44aca2029c9bd0f3b22341d7bce68e13844dfc40"
  end
  version "1.8.0"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
