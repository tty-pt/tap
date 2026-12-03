class NdMobGl < Formula
  desc "nd-mob-gl binary package"
  homepage "https://github.com/tty-pt/nd-mob-gl"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-mob-gl/releases/download/v0.1.1/nd-mob-gl-0.1.1-brew-arm64.tar.gz"
    sha256 "4fe3e7bd2e7ca93f57f8ee260b10feabf8ad1e43ce71b5609c0a5b588b218915"
  else
    url "https://github.com/tty-pt/nd-mob-gl/releases/download/v0.1.1/nd-mob-gl-0.1.1-brew-x86_64.tar.gz"
    sha256 "9451af82bf7f193b3b9a8fbc97a7f744d028f8f5c1405b9a8863ab366463d131"
  end
  version "0.1.1"
  depends_on "libstele"
  depends_on "libxylem"
  depends_on "liblamina"
  depends_on "nd-mob"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
