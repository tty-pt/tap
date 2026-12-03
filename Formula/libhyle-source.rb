class LibhyleSource < Formula
  desc "libhyle-source binary package"
  homepage "https://github.com/tty-pt/libhyle-source"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libhyle-source/releases/download/v1.4.3/libhyle-source-1.4.3-brew-arm64.tar.gz"
    sha256 "562fe3cf87fa0be64e09f6d18a6b62af8ac751e06055be524013a4578ff0687f"
  else
    url "https://github.com/tty-pt/libhyle-source/releases/download/v1.4.3/libhyle-source-1.4.3-brew-x86_64.tar.gz"
    sha256 "ee12fa8060a9649f20d878af383fb1aa142d3ac3710258697ab2c61b4582abbf"
  end
  version "1.4.3"
  depends_on "libstele"
  depends_on "libcorm"
  depends_on "liblemma"
  depends_on "libhyle"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
