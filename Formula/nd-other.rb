class NdOther < Formula
  desc "nd-other binary package"
  homepage "https://github.com/tty-pt/nd-other"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-other/releases/download/v1.0.4/nd-other-1.0.4-brew-arm64.tar.gz"
    sha256 "a11ea3a1fb44e35c27a8c7f7de83bd341898f45e9d2107eae809fbf9929ac1b1"
  else
    url "https://github.com/tty-pt/nd-other/releases/download/v1.0.4/nd-other-1.0.4-brew-x86_64.tar.gz"
    sha256 "95555012bc569258f1bf591b2db7f7d0c0cc397432f998c8790821ff5b1e1de3"
  end
  version "1.0.4"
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
