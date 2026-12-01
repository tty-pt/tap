class Libhyle < Formula
  desc "libhyle binary package"
  homepage "https://github.com/tty-pt/libhyle"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libhyle/releases/download/v1.7.5/libhyle-1.7.5-brew-arm64.tar.gz"
    sha256 "78404d27e1d281ebd750bb33d34f271041feb9cb8777d8e0990e798c810d856f"
  else
    url "https://github.com/tty-pt/libhyle/releases/download/v1.7.5/libhyle-1.7.5-brew-x86_64.tar.gz"
    sha256 "e5a81c6bd860717bd039efbf6b2825bb4ad74e7757c8b29041590e5aa8f132b1"
  end
  version "1.7.5"
  depends_on "libstele"
  depends_on "libcorm"
  depends_on "liblemma"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
