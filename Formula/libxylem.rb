class Libxylem < Formula
  desc "libxylem binary package"
  homepage "https://github.com/tty-pt/libxylem"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libxylem/releases/download/v1.9.2/libxylem-1.9.2-brew-arm64.tar.gz"
    sha256 "c032f63279ac1fb1d718c3e6cfbdf3d4aa2e4b22bbbbeae7f08352eaa69e6c48"
  else
    url "https://github.com/tty-pt/libxylem/releases/download/v1.9.2/libxylem-1.9.2-brew-x86_64.tar.gz"
    sha256 "e0fc39e034982ee974dd75cbd217c60444a617a71aaa79ffce299d4cbdedc454"
  end
  version "1.9.2"
  depends_on "libstele"
  depends_on "libcorm"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
