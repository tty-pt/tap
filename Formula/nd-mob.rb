class NdMob < Formula
  desc "nd-mob binary package"
  homepage "https://github.com/tty-pt/nd-mob"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-mob/releases/download/v1.1.1/nd-mob-1.1.1-brew-arm64.tar.gz"
    sha256 "8350c28963e6e508590f3db57756809ad328a1baa8db73edfa997b29c6e816f8"
  else
    url "https://github.com/tty-pt/nd-mob/releases/download/v1.1.1/nd-mob-1.1.1-brew-x86_64.tar.gz"
    sha256 "21f6d5b3846b4aff8ec0af426de7ee6749cacb125a40074156b2edd8866e62ab"
  end
  version "1.1.1"
  depends_on "libstele"
  depends_on "axil-nd"
  depends_on "libxylem"
  depends_on "nd-attr"
  depends_on "nd-fight"
  depends_on "nd-plant"
  depends_on "nd-race"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
