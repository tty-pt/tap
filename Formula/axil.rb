class Axil < Formula
  desc "axil binary package"
  homepage "https://github.com/tty-pt/axil"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/axil/releases/download/v1.10.0/axil-1.10.0-brew-arm64.tar.gz"
    sha256 "f41789bc5bfecf3278aa8d782666ad4b4724cc8e095b7a868004a80ed8bfa78b"
  else
    url "https://github.com/tty-pt/axil/releases/download/v1.10.0/axil-1.10.0-brew-x86_64.tar.gz"
    sha256 "286d819e26bff80bd043b851f458878f62f196a99caba98d65708aa788df2a0d"
  end
  version "1.10.0"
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
