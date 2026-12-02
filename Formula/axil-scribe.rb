class AxilScribe < Formula
  desc "axil-scribe binary package"
  homepage "https://github.com/tty-pt/axil-scribe"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/axil-scribe/releases/download/v0.1.3/axil-scribe-0.1.3-brew-arm64.tar.gz"
    sha256 "d8c1511c7412f1f4f3aea04a69ad7bbfeaa6ea9147e7b14e7e4a5c29ee6f37b6"
  else
    url "https://github.com/tty-pt/axil-scribe/releases/download/v0.1.3/axil-scribe-0.1.3-brew-x86_64.tar.gz"
    sha256 "87e0fba94ceb1efe6f46f6cf13f3f4c01f7e77fa1af4109284e137f1cb9a41bc"
  end
  version "0.1.3"
  depends_on "axil"
  depends_on "libxylem"
  depends_on "libstele"
  depends_on "libcorm"
  depends_on "liblemma"
  depends_on "libhyle"
  depends_on "libbud"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
