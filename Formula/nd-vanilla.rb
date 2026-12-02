class NdVanilla < Formula
  desc "nd-vanilla binary package"
  homepage "https://github.com/tty-pt/nd-vanilla"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-vanilla/releases/download/v1.0.4/nd-vanilla-1.0.4-brew-arm64.tar.gz"
    sha256 "d6c6823a658e537787ef8f506df0522245b999170e370c0534a4c215351a8e9f"
  else
    url "https://github.com/tty-pt/nd-vanilla/releases/download/v1.0.4/nd-vanilla-1.0.4-brew-x86_64.tar.gz"
    sha256 "33a669e57910fea33b30d7b2c68ee873086649666692717db4eab339235d6894"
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
