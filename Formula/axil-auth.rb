class AxilAuth < Formula
  desc "axil-auth binary package"
  homepage "https://github.com/tty-pt/axil-auth"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/axil-auth/releases/download/v1.4.0/axil-auth-1.4.0-brew-arm64.tar.gz"
    sha256 "9e3fd6e303f71d999b3b7bb339bda440812c5b26dca4a81d18219c83b5859bfe"
  else
    url "https://github.com/tty-pt/axil-auth/releases/download/v1.4.0/axil-auth-1.4.0-brew-x86_64.tar.gz"
    sha256 "b301320533e0caef38972300c5694b5a63ea77691d7afc2c77074b5a6d3ee1a6"
  end
  version "1.4.0"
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
