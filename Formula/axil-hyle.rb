class AxilHyle < Formula
  desc "axil-hyle binary package"
  homepage "https://github.com/tty-pt/axil-hyle"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/axil-hyle/releases/download/v1.2.0/axil-hyle-1.2.0-brew-arm64.tar.gz"
    sha256 "cd710cd0d476fcd72f9914eb27ae69f10e3168d4819af49bdfee5b29bace4b21"
  else
    url "https://github.com/tty-pt/axil-hyle/releases/download/v1.2.0/axil-hyle-1.2.0-brew-x86_64.tar.gz"
    sha256 "22f2e6ca62a61e343cb58ecde5df5ce799c79303eca8dcacb27baaf1c08e4ac6"
  end
  version "1.2.0"
  depends_on "axil"
  depends_on "libstele"
  depends_on "libcorm"
  depends_on "libxylem"
  depends_on "libhyle"
  depends_on "libhyle-source"
  depends_on "axil-auth"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
