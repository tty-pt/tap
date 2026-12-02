class Libstele < Formula
  desc "libstele binary package"
  homepage "https://github.com/tty-pt/libstele"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libstele/releases/download/v1.10.0/libstele-1.10.0-brew-arm64.tar.gz"
    sha256 "d986ace1368344426c2c4df65442fd6781fc628952581f302983c0d2e6c80957"
  else
    url "https://github.com/tty-pt/libstele/releases/download/v1.10.0/libstele-1.10.0-brew-x86_64.tar.gz"
    sha256 "a60d016223eaa59b710c9ed6d1cd019e40bfa760e62d6287e1b596ecf3a4213d"
  end
  version "1.10.0"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
