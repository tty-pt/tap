class AxilAuth < Formula
  desc "axil-auth binary package"
  homepage "https://github.com/tty-pt/axil-auth"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/axil-auth/releases/download/v1.3.5/axil-auth-1.3.5-brew-arm64.tar.gz"
    sha256 "f7cb33725ab6d1a6676d84fd6b07cb5d618568b041f6281f9dfc65aa288fcd0f"
  else
    url "https://github.com/tty-pt/axil-auth/releases/download/v1.3.5/axil-auth-1.3.5-brew-x86_64.tar.gz"
    sha256 "e95f9f32e90fa8384c8f54bc5baf1d7530ccb403e490bedb64c03106e39af816"
  end
  version "1.3.5"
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
