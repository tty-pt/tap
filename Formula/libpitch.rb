class Libpitch < Formula
  desc "libpitch binary package"
  homepage "https://github.com/tty-pt/libpitch"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libpitch/releases/download/v1.0.3/libpitch-1.0.3-brew-arm64.tar.gz"
    sha256 "b1ba924970de6366f0628f0b7c9d580e6fd2491a25390102cd00902935f663ee"
  else
    url "https://github.com/tty-pt/libpitch/releases/download/v1.0.3/libpitch-1.0.3-brew-x86_64.tar.gz"
    sha256 "93d231776e20a6ae2dc08ae1bafb23a210d40895c1679c660d2101efc95925b0"
  end
  version "1.0.3"
  depends_on "libstele"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
