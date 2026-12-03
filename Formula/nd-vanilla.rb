class NdVanilla < Formula
  desc "nd-vanilla binary package"
  homepage "https://github.com/tty-pt/nd-vanilla"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-vanilla/releases/download/v1.0.5/nd-vanilla-1.0.5-brew-arm64.tar.gz"
    sha256 "89e1d7a7ea028e0c70cfbdbfe839b032e21b29b51a47c662aa9db9e1e84d4850"
  else
    url "https://github.com/tty-pt/nd-vanilla/releases/download/v1.0.5/nd-vanilla-1.0.5-brew-x86_64.tar.gz"
    sha256 "89d4de99288404f6cebc2d7c0e8771bf4d06051b362f18c5d29188adee8a3571"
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
