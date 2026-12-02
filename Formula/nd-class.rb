class NdClass < Formula
  desc "nd-class binary package"
  homepage "https://github.com/tty-pt/nd-class"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-class/releases/download/v1.0.4/nd-class-1.0.4-brew-arm64.tar.gz"
    sha256 "8621ee4de69334a77cf5c7372654fbf6a2953c281ec7035e157a233e5d697f86"
  else
    url "https://github.com/tty-pt/nd-class/releases/download/v1.0.4/nd-class-1.0.4-brew-x86_64.tar.gz"
    sha256 "c06709271f79334cbf4aa4ca14ef6769ae0b7fcc65468d9343333388b332d125"
  end
  version "1.0.4"
  depends_on "libstele"
  depends_on "axil-nd"
  depends_on "libxylem"
  depends_on "nd-level"
  depends_on "nd-attr"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
