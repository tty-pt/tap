class AxilTty < Formula
  desc "axil-tty binary package"
  homepage "https://github.com/tty-pt/axil-tty"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/axil-tty/releases/download/v1.6.7/axil-tty-1.6.7-brew-arm64.tar.gz"
    sha256 "9eb093615fbb23f624c62c4f24d21b1b86acf4606629ee8faf781f6b7c628abc"
  else
    url "https://github.com/tty-pt/axil-tty/releases/download/v1.6.7/axil-tty-1.6.7-brew-x86_64.tar.gz"
    sha256 "4fdc096155a5f9dc559bf98baa73370f93f3cc2677f71d217d545c4ae6b6f312"
  end
  version "1.6.7"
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
