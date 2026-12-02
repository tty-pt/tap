class NdMob < Formula
  desc "nd-mob binary package"
  homepage "https://github.com/tty-pt/nd-mob"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-mob/releases/download/v1.1.0/nd-mob-1.1.0-brew-arm64.tar.gz"
    sha256 "96101f2e34f615d5808b9d5a04709c205de223861d5589d38fe6bc2f102638de"
  else
    url "https://github.com/tty-pt/nd-mob/releases/download/v1.1.0/nd-mob-1.1.0-brew-x86_64.tar.gz"
    sha256 "51791b617518526bd3ae5f08cf161aef10e303bb9168c3a97cc201d1718db948"
  end
  version "1.1.0"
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
