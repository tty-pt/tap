class Libcorolla < Formula
  desc "libcorolla binary package"
  homepage "https://github.com/tty-pt/libcorolla"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libcorolla/releases/download/v1.0.1/libcorolla-1.0.1-brew-arm64.tar.gz"
    sha256 "f76c8ff316dce045239e9934f31a89de8357c880a4359aea78cad4ec6927f1a9"
  else
    url "https://github.com/tty-pt/libcorolla/releases/download/v1.0.1/libcorolla-1.0.1-brew-x86_64.tar.gz"
    sha256 "40e55863fded1924f6e4c9d4594f30ac06203f380152ead19878ece9988f6abf"
  end
  version "1.0.1"
  depends_on "libstele"
  depends_on "libchaff"
  depends_on "xxhash"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
