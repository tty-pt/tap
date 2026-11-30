class Libstele < Formula
  desc "libstele binary package"
  homepage "https://github.com/tty-pt/libstele"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libstele/releases/download/v1.8.0/libstele-1.8.0-brew-arm64.tar.gz"
    sha256 "710ab7991fffecb162b9c0b0d0a04f357455a9bf3279ad3a0e3345931e73c463"
  else
    url "https://github.com/tty-pt/libstele/releases/download/v1.8.0/libstele-1.8.0-brew-x86_64.tar.gz"
    sha256 "49ea1ac0d05931d3699c379e4559cd712ae848e3044f8976a8fad1cfa0ac454f"
  end
  version "1.8.0"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
