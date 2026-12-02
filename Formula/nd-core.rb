class NdCore < Formula
  desc "nd-core binary package"
  homepage "https://github.com/tty-pt/nd-core"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-core/releases/download/v1.1.2/nd-core-1.1.2-brew-arm64.tar.gz"
    sha256 "28109d96001892d42efb3d9441557ad4168795312422dc912b466c655a68dbff"
  else
    url "https://github.com/tty-pt/nd-core/releases/download/v1.1.2/nd-core-1.1.2-brew-x86_64.tar.gz"
    sha256 "7062e67bb30c31a45bc6c4b834cf46637c212ad15e289daf2ff70bf387827477"
  end
  version "1.1.2"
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
