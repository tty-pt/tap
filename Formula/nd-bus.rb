class NdBus < Formula
  desc "nd-bus binary package"
  homepage "https://github.com/tty-pt/nd-bus"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-bus/releases/download/v0.1.0/nd-bus-0.1.0-brew-arm64.tar.gz"
    sha256 "1c9f87e9a7d7ffeb0f31c072b1e02a12c853c937ddf50a24bc992a6d385b70c7"
  else
    url "https://github.com/tty-pt/nd-bus/releases/download/v0.1.0/nd-bus-0.1.0-brew-x86_64.tar.gz"
    sha256 "2fb11b4d022076c71dd4a7e4c35a945ed2e3e304b1428698c4764c592c53e1cc"
  end
  version "0.1.0"
  depends_on "libstele"
  depends_on "libcorm"
  depends_on "libxylem"
  depends_on "axil-nd"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
