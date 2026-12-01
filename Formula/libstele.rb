class Libstele < Formula
  desc "libstele binary package"
  homepage "https://github.com/tty-pt/libstele"
  if Hardware::CPU.arm?
    url "https://github.com/tty-pt/libstele/releases/download/v1.9.0/libstele-1.9.0-brew-arm64.tar.gz"
    sha256 "8a699e891671b209acdec7b299f31227310224fb093fa0549ee7f92a9d8446e6"
  else
    url "https://github.com/tty-pt/libstele/releases/download/v1.9.0/libstele-1.9.0-brew-x86_64.tar.gz"
    sha256 "c1d182e2a178cfefe176d75b80ae25b8a62e5f6a6ed55c66b162052a980cbf3b"
  end
  version "1.9.0"

  def install
    prefix.install Dir["*"]
  end

  test do
    system "true"
  end
end
