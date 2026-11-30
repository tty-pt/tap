class Libstele < Formula
  desc "libstele binary package"
  homepage "https://github.com/tty-pt/libstele"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libstele/releases/download/v1.8.1/libstele-1.8.1-brew-arm64.tar.gz"
    sha256 "937323ac4e0e5e9b8948ebb35c3d37b76658ac8c38d81160e03f2da273fef41c"
  else
    url "https://github.com/tty-pt/libstele/releases/download/v1.8.1/libstele-1.8.1-brew-x86_64.tar.gz"
    sha256 "9ea123b373aa5e85ab57a3a09c37eab0e4efc962d3dbafe6a845bfceacb9b105"
  end
  version "1.8.1"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
