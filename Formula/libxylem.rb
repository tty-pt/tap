class Libxylem < Formula
  desc "libxylem binary package"
  homepage "https://github.com/tty-pt/libxylem"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libxylem/releases/download/v1.9.1/libxylem-1.9.1-brew-arm64.tar.gz"
    sha256 "de7fb3df70b1eeddfe156452e682b7e19186fe3c70b0cb9faffca704b9df6879"
  else
    url "https://github.com/tty-pt/libxylem/releases/download/v1.9.1/libxylem-1.9.1-brew-x86_64.tar.gz"
    sha256 "90a7a2e1a739bcd864ae8579c5b02edd829344231ca809b439f1a6a6f34733f5"
  end
  version "1.9.1"
  depends_on "libstele"
  depends_on "libcorm"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
