class Axil < Formula
  desc "axil binary package"
  homepage "https://github.com/tty-pt/axil"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/axil/releases/download/v1.9.0/axil-1.9.0-brew-arm64.tar.gz"
    sha256 "c152ca36b819dac6070b524074ede234d83e0466c3243f6a35f2a101f9768f09"
  else
    url "https://github.com/tty-pt/axil/releases/download/v1.9.0/axil-1.9.0-brew-x86_64.tar.gz"
    sha256 "eaceb3751a83e2100276a664358eedf229792608b8354b4ecefe52d696289ee1"
  end
  version "1.9.0"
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
