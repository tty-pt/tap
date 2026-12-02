class NdFight < Formula
  desc "nd-fight binary package"
  homepage "https://github.com/tty-pt/nd-fight"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-fight/releases/download/v1.0.4/nd-fight-1.0.4-brew-arm64.tar.gz"
    sha256 "8086ffe07363ebb1696db8ae77f115fbd89a9261bcd5270bd25558218b9e7929"
  else
    url "https://github.com/tty-pt/nd-fight/releases/download/v1.0.4/nd-fight-1.0.4-brew-x86_64.tar.gz"
    sha256 "971efdacbc6be333d50092ad5010a1c5114b627cbc929dc33027e51eb8ef971b"
  end
  version "1.0.4"
  depends_on "libstele"
  depends_on "axil-nd"
  depends_on "libxylem"
  depends_on "nd-attr"
  depends_on "nd-level"
  depends_on "nd-mortal"
  depends_on "nd-core"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
