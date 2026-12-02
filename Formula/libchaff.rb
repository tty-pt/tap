class Libchaff < Formula
  desc "libchaff binary package"
  homepage "https://github.com/tty-pt/libchaff"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libchaff/releases/download/v1.3.1/libchaff-1.3.1-brew-arm64.tar.gz"
    sha256 "2b6e5ed57059aebf479fa3d1c80710e28d46eda7633082f08d512de96525fcc0"
  else
    url "https://github.com/tty-pt/libchaff/releases/download/v1.3.1/libchaff-1.3.1-brew-x86_64.tar.gz"
    sha256 "18b961f427d9569b35d40748d656e443332841c0f34b32cb0aafd0843cc00a12"
  end
  version "1.3.1"
  depends_on "libstele"
  depends_on "xxhash"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
