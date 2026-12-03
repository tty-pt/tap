class NdWts < Formula
  desc "nd-wts binary package"
  homepage "https://github.com/tty-pt/nd-wts"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-wts/releases/download/v1.0.5/nd-wts-1.0.5-brew-arm64.tar.gz"
    sha256 "e3fdf4c1a3bd2410a020e78ad98bee925a00a2b6e7598a9d38d419a19505aec8"
  else
    url "https://github.com/tty-pt/nd-wts/releases/download/v1.0.5/nd-wts-1.0.5-brew-x86_64.tar.gz"
    sha256 "7b51d585a7adf7215dca779f5fe28c6e66795fe7f76f7ba470863f563a00a5a3"
  end
  version "1.0.5"
  depends_on "libstele"
  depends_on "axil-nd"
  depends_on "libxylem"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
