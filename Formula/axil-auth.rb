class AxilAuth < Formula
  desc "axil-auth binary package"
  homepage "https://github.com/tty-pt/axil-auth"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/axil-auth/releases/download/v1.3.8/axil-auth-1.3.8-brew-arm64.tar.gz"
    sha256 "b152b3b1a1f658c3db02e8088a17ce64cc14f7569a0d18e848bcff6f198d50b4"
  else
    url "https://github.com/tty-pt/axil-auth/releases/download/v1.3.8/axil-auth-1.3.8-brew-x86_64.tar.gz"
    sha256 "b386be6ca83a2830551ec48a488da366425b7253effc3ba7ec6cbdf9890e10a8"
  end
  version "1.3.8"
  depends_on "axil"
  depends_on "libcorm"
  depends_on "libxylem"
  depends_on "libstele"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
