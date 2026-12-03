class NdOther < Formula
  desc "nd-other binary package"
  homepage "https://github.com/tty-pt/nd-other"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-other/releases/download/v1.0.5/nd-other-1.0.5-brew-arm64.tar.gz"
    sha256 "554619a2b891cf4fbffbc2d910006500770fbac722d6ba6755ae0c6f6216a356"
  else
    url "https://github.com/tty-pt/nd-other/releases/download/v1.0.5/nd-other-1.0.5-brew-x86_64.tar.gz"
    sha256 "f28cf962e563c053d527bb1b2310a91bb9137ce585df9e7a4cb99f3765466bce"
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
