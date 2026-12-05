class Libcorm < Formula
  desc "libcorm binary package"
  homepage "https://github.com/tty-pt/libcorm"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libcorm/releases/download/v2.5.4/libcorm-2.5.4-brew-arm64.tar.gz"
    sha256 "0937c98566a58362be15c09cb5c2a26e03da350899f5808f969247285ed81093"
  else
    url "https://github.com/tty-pt/libcorm/releases/download/v2.5.4/libcorm-2.5.4-brew-x86_64.tar.gz"
    sha256 "12b25cd4edc3d1be2ff76463b28b25340d7074d15919f8a17137979ab76480be"
  end
  version "2.5.4"
  depends_on "libstele"
  depends_on "xxhash"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
