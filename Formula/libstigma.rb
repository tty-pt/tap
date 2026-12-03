class Libstigma < Formula
  desc "libstigma binary package"
  homepage "https://github.com/tty-pt/libstigma"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libstigma/releases/download/v0.3.1/libstigma-0.3.1-brew-arm64.tar.gz"
    sha256 "706407d79bb95e243c103fdb432277deb23065a7d4c5454273770e023fb7ed37"
  else
    url "https://github.com/tty-pt/libstigma/releases/download/v0.3.1/libstigma-0.3.1-brew-x86_64.tar.gz"
    sha256 "af2daaee23280c178523140a13573d18deeb4fe50395eabff864fb7c34ec78b5"
  end
  version "0.3.1"
  depends_on "libstele"
  depends_on "cmake"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
