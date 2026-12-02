class AxilAuren < Formula
  desc "axil-auren binary package"
  homepage "https://github.com/tty-pt/axil-auren"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/axil-auren/releases/download/v1.6.4/axil-auren-1.6.4-brew-arm64.tar.gz"
    sha256 "d467ad0e5bbdffd11fe772bee7bbed025b193e4dd788a994bf95ed62b57d5a1f"
  else
    url "https://github.com/tty-pt/axil-auren/releases/download/v1.6.4/axil-auren-1.6.4-brew-x86_64.tar.gz"
    sha256 "616cf12c732f3164d4b5da9ab724bb348f361b0bc2944ae2cf337e57ce1b0473"
  end
  version "1.6.4"
  depends_on "axil"
  depends_on "libxylem"
  depends_on "libstele"
  depends_on "libcorm"
  depends_on "libsepal"
  depends_on "cmake"
  depends_on "libomp"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
