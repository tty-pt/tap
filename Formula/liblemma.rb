class Liblemma < Formula
  desc "liblemma binary package"
  homepage "https://github.com/tty-pt/liblemma"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/liblemma/releases/download/v1.4.3/liblemma-1.4.3-brew-arm64.tar.gz"
    sha256 "75482e05a2bdc882edf1fff20b799c193559cfb140b45a66928828ddb2ec0833"
  else
    url "https://github.com/tty-pt/liblemma/releases/download/v1.4.3/liblemma-1.4.3-brew-x86_64.tar.gz"
    sha256 "b5098e5a315b77868aeb6c791a7aacd75c0e2f6783ec93dcf93da0c4971a9673"
  end
  version "1.4.3"
  depends_on "libstele"
  depends_on "libcorm"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
