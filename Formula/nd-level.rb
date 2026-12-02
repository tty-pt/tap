class NdLevel < Formula
  desc "nd-level binary package"
  homepage "https://github.com/tty-pt/nd-level"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-level/releases/download/v1.0.5/nd-level-1.0.5-brew-arm64.tar.gz"
    sha256 "0e7c61ea072ec5731f09853c801e80695c925acf8f5392ca64562a41be295c36"
  else
    url "https://github.com/tty-pt/nd-level/releases/download/v1.0.5/nd-level-1.0.5-brew-x86_64.tar.gz"
    sha256 "9acdff9a9f39fdeccb7c15cdc1346412764b540573c400d6e6bf4a601e17a0ff"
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
