class Libcorm < Formula
  desc "libcorm binary package"
  homepage "https://github.com/tty-pt/libcorm"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libcorm/releases/download/v2.5.0/libcorm-2.5.0-brew-arm64.tar.gz"
    sha256 "383a6c550eb67fa83fafa5f31ad3b071c8099ff6428fb521b7235898e4aad085"
  else
    url "https://github.com/tty-pt/libcorm/releases/download/v2.5.0/libcorm-2.5.0-brew-x86_64.tar.gz"
    sha256 "7a18c533cc0e12e59f43bcc9fa2362701d6231fea5d201c31955b837f4501959"
  end
  version "2.5.0"
  depends_on "libstele"
  depends_on "xxhash"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
