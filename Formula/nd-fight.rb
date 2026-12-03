class NdFight < Formula
  desc "nd-fight binary package"
  homepage "https://github.com/tty-pt/nd-fight"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/nd-fight/releases/download/v1.0.5/nd-fight-1.0.5-brew-arm64.tar.gz"
    sha256 "eee48ef6d30a9cc09dc0775fdf338e160ec555986dc31ac6aa60f08f2795fb51"
  else
    url "https://github.com/tty-pt/nd-fight/releases/download/v1.0.5/nd-fight-1.0.5-brew-x86_64.tar.gz"
    sha256 "50125594cd0883f7592dd18d0c3679d767d5d6b8989081b123f3db161f074195"
  end
  version "1.0.5"
  depends_on "libstele"
  depends_on "axil-nd"
  depends_on "libxylem"
  depends_on "nd-attr"
  depends_on "nd-level"
  depends_on "nd-mortal"
  depends_on "nd-core"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
