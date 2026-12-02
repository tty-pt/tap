class Axil < Formula
  desc "axil binary package"
  homepage "https://github.com/tty-pt/axil"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/axil/releases/download/v1.9.1/axil-1.9.1-brew-arm64.tar.gz"
    sha256 "d24f18b95b4c43d25bfa529bf5eff2892f3f9906c848ed3c6bbdfd909fa9fd7e"
  else
    url "https://github.com/tty-pt/axil/releases/download/v1.9.1/axil-1.9.1-brew-x86_64.tar.gz"
    sha256 "2c62820796d93b1887e0420edbda4eb04f174acf0b13458295db06ffecf71e86"
  end
  version "1.9.1"
  depends_on "libstele"
  depends_on "libcorm"
  depends_on "libxylem"
  depends_on "openssl"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
