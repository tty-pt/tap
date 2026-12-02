class Libchaff < Formula
  desc "libchaff binary package"
  homepage "https://github.com/tty-pt/libchaff"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libchaff/releases/download/v1.3.0/libchaff-1.3.0-brew-arm64.tar.gz"
    sha256 "014bc0a4e2f20af63a88ab86143df661f1909a242ecc8a7b37695bddaa0058d3"
  else
    url "https://github.com/tty-pt/libchaff/releases/download/v1.3.0/libchaff-1.3.0-brew-x86_64.tar.gz"
    sha256 "0c47eeb6c26e378e19ca47ecce83919f29211de948981ef36369ac88c254de8b"
  end
  version "1.3.0"
  depends_on "libstele"
  depends_on "xxhash"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
