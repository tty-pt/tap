class NdAttr < Formula
  desc "nd-attr binary package"
  homepage "https://github.com/tty-pt/nd-attr"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-attr/releases/download/v1.0.3/nd-attr-1.0.3-brew-arm64.tar.gz"
    sha256 "d91f9b56bb5bd5d84732fe005255852d3ce7f3a0aeb593a4741481a710fe1bdd"
  else
    url "https://github.com/tty-pt/nd-attr/releases/download/v1.0.3/nd-attr-1.0.3-brew-x86_64.tar.gz"
    sha256 "ebe2529cca66019108eeeb9d2320b4fd8de10d77a5f94a7f0bdbb49d5f25471e"
  end
  version "1.0.3"
  depends_on "libstele"
  depends_on "axil-nd"
  depends_on "libxylem"
  depends_on "nd-level"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
