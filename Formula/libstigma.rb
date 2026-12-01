class Libstigma < Formula
  desc "libstigma binary package"
  homepage "https://github.com/tty-pt/libstigma"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libstigma/releases/download/v0.2.1/libstigma-0.2.1-brew-arm64.tar.gz"
    sha256 "534afba538495733e86adcf22c5a6626c5bba34523e34141f199193a9deae8a7"
  else
    url "https://github.com/tty-pt/libstigma/releases/download/v0.2.1/libstigma-0.2.1-brew-x86_64.tar.gz"
    sha256 "e0e5d31fe1404a7285446e77161a12f435219a7f770be7e1ba1f4798d910231e"
  end
  version "0.2.1"
  depends_on "libstele"
  depends_on "cmake"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
