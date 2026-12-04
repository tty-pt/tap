class Libstele < Formula
  desc "libstele binary package"
  homepage "https://github.com/tty-pt/libstele"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libstele/releases/download/v1.10.1/libstele-1.10.1-brew-arm64.tar.gz"
    sha256 "5dc73326cc8fe13adb7223781e9b2a61c87c2f2daf2891165368b6abc0e7dcaa"
  else
    url "https://github.com/tty-pt/libstele/releases/download/v1.10.1/libstele-1.10.1-brew-x86_64.tar.gz"
    sha256 "315602b20333be9eb6a6a66feb536834394efc5dffdb41d0854ec0fed7074297"
  end
  version "1.10.1"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
