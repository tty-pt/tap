class NdPlant < Formula
  desc "nd-plant binary package"
  homepage "https://github.com/tty-pt/nd-plant"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-plant/releases/download/v1.1.0/nd-plant-1.1.0-brew-arm64.tar.gz"
    sha256 "68549a9234eacc9901499d75f514954e64189602b5b4d9a4b6154152092681d0"
  else
    url "https://github.com/tty-pt/nd-plant/releases/download/v1.1.0/nd-plant-1.1.0-brew-x86_64.tar.gz"
    sha256 "566fcae9dc49a1b5095dbf679b819bfe0bb65d5e6e0e9c5132e29cd00a778d05"
  end
  version "1.1.0"
  depends_on "libstele"
  depends_on "libcorm"
  depends_on "axil-nd"
  depends_on "libxylem"
  depends_on "nd-drink"
  depends_on "nd-core"
  depends_on "xxhash"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
