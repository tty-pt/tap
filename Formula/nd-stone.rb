class NdStone < Formula
  desc "nd-stone binary package"
  homepage "https://github.com/tty-pt/nd-stone"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-stone/releases/download/v1.1.0/nd-stone-1.1.0-brew-arm64.tar.gz"
    sha256 "3986b31e8192dae1f3264b1e09a30c615ad5bc2063644d7a5655c070c3406560"
  else
    url "https://github.com/tty-pt/nd-stone/releases/download/v1.1.0/nd-stone-1.1.0-brew-x86_64.tar.gz"
    sha256 "1c10ac0defb4fd013a20e14c285e61ac8cfe096959f0fc79e4897b77f6cb7afb"
  end
  version "1.1.0"
  depends_on "libstele"
  depends_on "libcorm"
  depends_on "axil-nd"
  depends_on "libxylem"
  depends_on "nd-core"
  depends_on "xxhash"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
