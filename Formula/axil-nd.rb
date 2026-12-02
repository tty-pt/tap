class AxilNd < Formula
  desc "axil-nd binary package"
  homepage "https://github.com/tty-pt/axil-nd"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/axil-nd/releases/download/v1.4.5/axil-nd-1.4.5-brew-arm64.tar.gz"
    sha256 "d7fcfe5c634223a396bd76b40a4a5a1627c6009e2f6a4195ad4e3522ca31529d"
  else
    url "https://github.com/tty-pt/axil-nd/releases/download/v1.4.5/axil-nd-1.4.5-brew-x86_64.tar.gz"
    sha256 "c7a6a5712121bb2a160bac5df67eef748b6e906daba81a87bda7c9c0402fbb70"
  end
  version "1.4.5"
  depends_on "axil"
  depends_on "libcorm"
  depends_on "libxylem"
  depends_on "libislet"
  depends_on "libstele"
  depends_on "axil-tty"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
