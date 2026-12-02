class AxilHyle < Formula
  desc "axil-hyle binary package"
  homepage "https://github.com/tty-pt/axil-hyle"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/axil-hyle/releases/download/v1.1.5/axil-hyle-1.1.5-brew-arm64.tar.gz"
    sha256 "aae63e2c26b59965800468c48198e9d4592a051fe2ae3bbd9c78b1694c5c55b1"
  else
    url "https://github.com/tty-pt/axil-hyle/releases/download/v1.1.5/axil-hyle-1.1.5-brew-x86_64.tar.gz"
    sha256 "a5dfb27850fef4c0a26c2d75aa944f2b4a2b89f2e815ffa878cc033edc710e83"
  end
  version "1.1.5"
  depends_on "axil"
  depends_on "libstele"
  depends_on "libcorm"
  depends_on "libxylem"
  depends_on "libhyle"
  depends_on "libhyle-source"
  depends_on "axil-auth"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
