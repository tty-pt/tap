class Libbud < Formula
  desc "libbud binary package"
  homepage "https://github.com/tty-pt/libbud"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libbud/releases/download/v1.4.3/libbud-1.4.3-brew-arm64.tar.gz"
    sha256 "d018196e49cdae1ff6458b290ce3cfa3d648a9e24f2975187abf8a31fa22c68b"
  else
    url "https://github.com/tty-pt/libbud/releases/download/v1.4.3/libbud-1.4.3-brew-x86_64.tar.gz"
    sha256 "752c7bd4afa6c0d4bfa6d26d959472b4824f465a99c61f621f07a6e21705f705"
  end
  version "1.4.3"
  depends_on "libstele"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
