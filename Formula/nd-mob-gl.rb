class NdMobGl < Formula
  desc "nd-mob-gl binary package"
  homepage "https://github.com/tty-pt/nd-mob-gl"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-mob-gl/releases/download/v0.1.0/nd-mob-gl-0.1.0-brew-arm64.tar.gz"
    sha256 "9b1c84deda4b55aaff9a3c9afc1629838d3068f9038f27847d987e85423be403"
  else
    url "https://github.com/tty-pt/nd-mob-gl/releases/download/v0.1.0/nd-mob-gl-0.1.0-brew-x86_64.tar.gz"
    sha256 "3c8e24ac76efb4094ec3aeee9091f60e1acc4cf66f167eafc08eecb6d1746c98"
  end
  version "0.1.0"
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
