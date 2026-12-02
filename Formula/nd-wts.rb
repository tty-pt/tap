class NdWts < Formula
  desc "nd-wts binary package"
  homepage "https://github.com/tty-pt/nd-wts"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-wts/releases/download/v1.0.4/nd-wts-1.0.4-brew-arm64.tar.gz"
    sha256 "61dca5640600ecb217c1b35b12e55fed732747b34982d2fc8ed61f72ffedebdd"
  else
    url "https://github.com/tty-pt/nd-wts/releases/download/v1.0.4/nd-wts-1.0.4-brew-x86_64.tar.gz"
    sha256 "1f25ff90a77d34b8c2855f084aa5f669f525949840ad69e569fa513f9d3d9c5e"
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
