class NdLevel < Formula
  desc "nd-level binary package"
  homepage "https://github.com/tty-pt/nd-level"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-level/releases/download/v1.0.6/nd-level-1.0.6-brew-arm64.tar.gz"
    sha256 "4fc798a5c74a83fea9bc5e673c08615973d8c50ebda48af614a3610e3277f181"
  else
    url "https://github.com/tty-pt/nd-level/releases/download/v1.0.6/nd-level-1.0.6-brew-x86_64.tar.gz"
    sha256 "fb4e362dad2fdf3213f953ef3645237a51a5636a5b8bb2b089196ccff2bfdf38"
  end
  version "1.0.6"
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
