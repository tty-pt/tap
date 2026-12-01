class Libjoint < Formula
  desc "libjoint binary package"
  homepage "https://github.com/tty-pt/libjoint"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libjoint/releases/download/v1.8.2/libjoint-1.8.2-brew-arm64.tar.gz"
    sha256 "9b8ab8b5016257031bf5a4de9eab3ee732cfdc149b152a521a287da42444bae0"
  else
    url "https://github.com/tty-pt/libjoint/releases/download/v1.8.2/libjoint-1.8.2-brew-x86_64.tar.gz"
    sha256 "fb7ccb491c6299bc37fcbb2c97d766e57177098f6dd18ab555167aaf673ebfac"
  end
  version "1.8.2"
  depends_on "libstele"
  depends_on "libcorm"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
