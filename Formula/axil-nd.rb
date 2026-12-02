class AxilNd < Formula
  desc "axil-nd binary package"
  homepage "https://github.com/tty-pt/axil-nd"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/axil-nd/releases/download/v1.4.2/axil-nd-1.4.2-brew-arm64.tar.gz"
    sha256 "5dc8b13ebebc235b3689db2178eddcf999e6784d0f77e5aabc1bfb1536059243"
  else
    url "https://github.com/tty-pt/axil-nd/releases/download/v1.4.2/axil-nd-1.4.2-brew-x86_64.tar.gz"
    sha256 "744e038c7befe58b237c571a2aaefc0b207bee3310fc608c24068a76d96b858e"
  end
  version "1.4.2"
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
